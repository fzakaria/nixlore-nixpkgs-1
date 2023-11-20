From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsraft: init at 0.21
Date: Mon, 20 Nov 2023 20:20:37 +0000
Message-ID: <268804.rc1399706862@nixpkgs.nixlore.dev>
In-Reply-To: <268804.patch.e4a0c05036e5@nixpkgs.nixlore.dev>
References: <268804@nixpkgs.nixlore.dev> <268804.patch.e4a0c05036e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268804#discussion_r1399706862
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1530,6 +1530,11 @@
>        fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A";
>      }];
>    };
> +  arthsmn = {

Add this in a separate commit before the one that adds the package,  titled

`maintainers: add arthsmn`
