From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coyim: add maintainer
Date: Sun, 20 Oct 2024 13:07:03 +0000
Message-ID: <350013.rc1807817372@nixpkgs.nixlore.dev>
In-Reply-To: <350013.patch.877334ef365a@nixpkgs.nixlore.dev>
References: <350013@nixpkgs.nixlore.dev> <350013.patch.877334ef365a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350013#discussion_r1807817372
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coyim/package.nix b/pkgs/by-name/co/coyim/package.nix
> @@ -24,16 +25,29 @@ buildGoModule {
> [...]
> +    cairo
> +    gdk-pixbuf
> +    gtk3
> +    adwaita-icon-theme
> +  ];
>  
> -  meta = {
> +  meta = with lib; {

```suggestion
  meta = {
```

Use of `with lib;` is discouraged, see #349756 for a reason ;)
