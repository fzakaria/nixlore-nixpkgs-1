From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-web-server: 2.32.1 -> 2.33.0
Date: Fri, 27 Sep 2024 20:41:57 +0000
Message-ID: <344819.rc1779134685@nixpkgs.nixlore.dev>
In-Reply-To: <344819.patch.ee3859ef2fd9@nixpkgs.nixlore.dev>
References: <344819@nixpkgs.nixlore.dev> <344819.patch.ee3859ef2fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344819#discussion_r1779134685
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/static-web-server/default.nix b/pkgs/servers/static-web-server/default.nix
> @@ -10,23 +10,18 @@
> [...]
>  
> -  patches = [
> -    (fetchpatch {
> -      url = "https://github.com/static-web-server/static-web-server/pull/466.patch";
> -      hash = "sha256-VYSoi6swG4nEFmGKvdEaJ05mJlxaXYsjs8cQai40P4g=";
> -    })
> -  ];
> +  patches = [ ];

This can probably be omitted
