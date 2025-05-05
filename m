From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 09:36:10 +0000
Message-ID: <404226.rc2073139742@nixpkgs.nixlore.dev>
In-Reply-To: <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2073139742
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
> @@ -0,0 +1,93 @@
> [...]
> +      ls target/release
> +      install -T -v target/*/release/liblux_lua${libExt} $out/${canonicalLuaVersion}/lux.so
> +    '';
> +
> +  cargoTestFlags = "--lib"; # Disable impure integration tests
> +
> +  meta = with lib; {
> +    description = "The Lua API for the Lux package manager";

```suggestion
    description = "Lua API for the Lux package manager";
```
