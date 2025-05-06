From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Tue, 06 May 2025 05:57:20 +0000
Message-ID: <404226.rc2074775242@nixpkgs.nixlore.dev>
In-Reply-To: <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2074775242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
> @@ -0,0 +1,89 @@
> [...]
> +      mkdir -p $out/${luaVersionDir}
> +      ls target/release
> +      install -T -v target/*/release/liblux_lua${libExt} $out/${luaVersionDir}/lux.so
> +    '';
> +
> +  cargoTestFlags = "--lib"; # Disable impure integration tests
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
