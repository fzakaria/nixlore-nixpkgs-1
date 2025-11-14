From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmy-lua-code-style: init at 1.5.7
Date: Fri, 14 Nov 2025 07:49:37 +0000
Message-ID: <323401.rc2526235658@nixpkgs.nixlore.dev>
In-Reply-To: <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
References: <323401@nixpkgs.nixlore.dev> <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323401#discussion_r2526235658
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmy-lua-code-style/package.nix b/pkgs/by-name/em/emmy-lua-code-style/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/CppCXY/EmmyLuaCodeStyle";
> +    changelog = "https://github.com/CppCXY/EmmyLuaCodeStyle/releases/tag/${self.version}";
> +    description = "Fast, powerful, and feature-rich Lua formatting and checking tool.";

```suggestion
    description = "Fast, powerful, and feature-rich Lua formatting and checking tool";
```
