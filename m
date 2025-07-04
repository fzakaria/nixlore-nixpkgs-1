From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar-shares-plugin: init at 0.5.0
Date: Fri, 04 Jul 2025 03:49:18 +0000
Message-ID: <408775.rc2184261906@nixpkgs.nixlore.dev>
In-Reply-To: <408775@nixpkgs.nixlore.dev>
References: <408775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408775#discussion_r2184261906
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/thunar-plugins/shares/default.nix b/pkgs/desktops/xfce/thunar-plugins/shares/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    xfconf
> +  ];
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
