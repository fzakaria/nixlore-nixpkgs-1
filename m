From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen-awesome-css: init at 2.3.4
Date: Tue, 13 May 2025 10:13:09 +0000
Message-ID: <406728.rc2086454251@nixpkgs.nixlore.dev>
In-Reply-To: <406728.patch.cfc124aff71e@nixpkgs.nixlore.dev>
References: <406728@nixpkgs.nixlore.dev> <406728.patch.cfc124aff71e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406728#discussion_r2086454251
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doxygen-awesome-css/package.nix b/pkgs/by-name/do/doxygen-awesome-css/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CSS theme for doxygen html-documentation with lots of customization parameters";

```suggestion
    changelog = "https://github.com/jothepro/doxygen-awesome-css/releases/tag/v${finalAttrs.version}";
    description = "CSS theme for doxygen html-documentation with lots of customization parameters";
```
