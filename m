From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-packager: Init at 0.11.5
Date: Sun, 13 Jul 2025 09:58:09 +0000
Message-ID: <424732.rc2203283067@nixpkgs.nixlore.dev>
In-Reply-To: <424732.patch.5af682ffd9c4@nixpkgs.nixlore.dev>
References: <424732@nixpkgs.nixlore.dev> <424732.patch.5af682ffd9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424732#discussion_r2203283067
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-packager/package.nix b/pkgs/by-name/ca/cargo-packager/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  pkg-config,
> +  libsoup_3,
> +  glib,
> +  gtk3,
> +  webkitgtk_4_1,
> +  xdotool,
> +}:

```suggestion
  nix-update-script,
}:
```
