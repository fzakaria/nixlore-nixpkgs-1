From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murex: fix shellPackage check
Date: Wed, 04 Sep 2024 07:27:43 +0000
Message-ID: <336428.rc1743212657@nixpkgs.nixlore.dev>
In-Reply-To: <336428.patch.e9d0064b02c2@nixpkgs.nixlore.dev>
References: <336428@nixpkgs.nixlore.dev> <336428.patch.e9d0064b02c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336428#discussion_r1743212657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/murex/default.nix b/pkgs/shells/murex/default.nix
> @@ -25,4 +25,8 @@ buildGoModule rec {
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ dit7ya kashw2 ];
>    };
> +

meta should come the very last
