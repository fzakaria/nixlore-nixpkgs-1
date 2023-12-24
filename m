From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Sun, 24 Dec 2023 18:54:00 +0000
Message-ID: <276496.rc1435867925@nixpkgs.nixlore.dev>
In-Reply-To: <276496.patch.7ead602f9376@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.patch.7ead602f9376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1435867925
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -148,21 +153,20 @@ in
> [...]
> -            root = cfg.package;
>              index = "index.php";
>              extraConfig = ''
> -              location ~* \.php(/|$) {
> -                fastcgi_split_path_info ^(.+\.php)(/.+)$;
> -                fastcgi_pass unix:${fpm.socket};
> -
> -                fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;

The archwiki references this param as well. Why was it removed?
