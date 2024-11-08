From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaprompt: install man page
Date: Fri, 08 Nov 2024 08:30:41 +0000
Message-ID: <354424.rc1833927139@nixpkgs.nixlore.dev>
In-Reply-To: <354424@nixpkgs.nixlore.dev>
References: <354424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354424#discussion_r1833927139
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luaprompt/package.nix b/pkgs/by-name/lu/luaprompt/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --set LUA_PATH "$LUA_PATH" \
> +      --set LUA_CPATH "$LUA_CPATH"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "An embeddable Lua command prompt as well as a stand-alone interpreter with pretty-printing and autocompletion";

```suggestion
    description = "Embeddable Lua command prompt as well as a stand-alone interpreter with pretty-printing and autocompletion";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
