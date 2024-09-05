From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove myself from maintainer list of packages I don't use anymore
Date: Thu, 05 Sep 2024 21:42:40 +0000
Message-ID: <339910.rc1746189774@nixpkgs.nixlore.dev>
In-Reply-To: <339910.patch.3732e94603ad@nixpkgs.nixlore.dev>
References: <339910@nixpkgs.nixlore.dev> <339910.patch.3732e94603ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339910#discussion_r1746189774
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10868,12 +10868,6 @@
>      githubId = 8798449;
>      name = "kidsan";
>    };
> -  kierdavis = {

Since you're removing yourself the commit message should be `maintainers: remove kierdavis`
