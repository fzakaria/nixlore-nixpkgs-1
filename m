From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Mon, 01 Apr 2024 14:50:10 +0000
Message-ID: <300104.rc1546408974@nixpkgs.nixlore.dev>
In-Reply-To: <300104.patch.698b8908d2d3@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev> <300104.patch.698b8908d2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#discussion_r1546408974
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10829,6 +10829,11 @@
>      }];
>      name = "Yaroslav Bolyukin";
>    };
> +  lachrymal = {

It's better to add an email although there is no standard yet. It is possible that when you abandon this account, others will still want to communicate with you about changes or removals of maintainer information.
