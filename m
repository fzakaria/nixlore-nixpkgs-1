From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 14:01:43 +0000
Message-ID: <383645.rc1963622891@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.a4c87a38533a@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.a4c87a38533a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963622891
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty-unwrapped/package.nix b/pkgs/by-name/gh/ghostty-unwrapped/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +      pandoc
> +      pkg-config
> +      removeReferencesTo
> +      zig_hook
> +    ]
> +    ++ lib.optionals (appRuntime == "gtk") [
> +      glib # Required for `glib-compile-schemas`
> +      wrapGAppsHook4

```suggestion
```
Let's combine with this with our wrapper to avoid having two
