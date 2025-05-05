From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 09:34:54 +0000
Message-ID: <404226.rc2073138219@nixpkgs.nixlore.dev>
In-Reply-To: <404226.patch.45c8c4b193a6@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.patch.45c8c4b193a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2073138219
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  postFixup = ''
> +    # Instruct Lux to search for the lux-specific shared libraries in the lux-lua bundle
> +    # (temporary solution, until https://github.com/nvim-neorocks/lux/issues/655 is implemented)
> +    wrapProgram $out/bin/lx --set LUX_LIB_DIR "${lux-lua-bundle}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A luxurious package manager for Lua";

```suggestion
    description = "Luxurious package manager for Lua";
```
