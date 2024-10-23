From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: init at 2.0.2
Date: Wed, 23 Oct 2024 08:48:58 +0000
Message-ID: <350476.rc1812232809@nixpkgs.nixlore.dev>
In-Reply-To: <350476@nixpkgs.nixlore.dev>
References: <350476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350476#discussion_r1812232809
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-pipeline/package.nix b/pkgs/by-name/gn/gnome-pipeline/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    gst_all_1.gst-plugins-bad
> +    gtuber
> +    glib-networking # For GIO_EXTRA_MODULES. Fixes "TLS support is not available"
> +  ];
> +
> +  # Pull in WebP support for YouTube avatars.
> +  # In postInstall to run before gappsWrapperArgsHook.
> +  postInstall = ''

```suggestion
  preFixup = ''
```
