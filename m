From: "marnas" <marnas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduktor-ctl: init at 0.4.0
Date: Mon, 25 Nov 2024 10:03:05 +0000
Message-ID: <355458.rc1856286939@nixpkgs.nixlore.dev>
In-Reply-To: <355458.rc1855203620@nixpkgs.nixlore.dev>
References: <355458@nixpkgs.nixlore.dev> <355458.rc1855203620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355458#discussion_r1856286939
X-GitHub-Login: marnas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4415,6 +4415,12 @@
>      githubId = 6487079;
>      name = "Dane Rieber";
>    };
> +  conduktorbot = {

It's a way for [conduktor](https://conduktor.io/) to be part of the maintainers for this package without depending on any specific employee, i.e. it's a shared account.
