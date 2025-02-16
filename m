From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hererocks: init at 0.25.1
Date: Sun, 16 Feb 2025 21:54:15 +0000
Message-ID: <364309.rc1957423034@nixpkgs.nixlore.dev>
In-Reply-To: <364309.patch.efcb22d903a7@nixpkgs.nixlore.dev>
References: <364309@nixpkgs.nixlore.dev> <364309.patch.efcb22d903a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364309#discussion_r1957423034
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hererocks/package.nix b/pkgs/by-name/he/hererocks/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  # No tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Tool for installing Lua and LuaRocks locally";
> +    homepage = "https://github.com/luarocks/hererocks";
> +    changelog = "https://github.com/luarocks/hererocks/blob/master/CHANGELOG.md";

good try, not quite right though:
```suggestion
    changelog = "https://github.com/luarocks/hererocks/blob/${version}/CHANGELOG.md";
```
