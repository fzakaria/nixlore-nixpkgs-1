From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sat, 06 Jul 2024 20:32:24 +0000
Message-ID: <322573.rc1667435941@nixpkgs.nixlore.dev>
In-Reply-To: <322573.patch.876c65c424b8@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.patch.876c65c424b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1667435941
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7542,6 +7542,7 @@ with pkgs;
>    timeline = callPackage ../applications/office/timeline { };
>  
>    tsm-client = callPackage ../tools/backup/tsm-client { };
> +

Please remove this.
