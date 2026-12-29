{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [ nodejs_22 python3 gnumake gcc pkg-config openssl zip unzip file ];
        shellHook = ''
          export npm_config_prefix="$HOME/.npm-global"
          export PATH="$npm_config_prefix/bin:$PATH"
          node -v
        '';
      };

      # запасной вариант, если тулкит тащит prebuilt-бинарники
      packages.${system}.fhs = pkgs.buildFHSEnv {
        name = "vela-fhs";
        targetPkgs = p: with p; [ nodejs_22 zlib stdenv.cc.cc.lib openssl glib nss ];
        runScript = "bash";
      };
    };
}
