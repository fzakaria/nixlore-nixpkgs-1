From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Thu, 17 Oct 2024 10:54:30 +0000
Message-ID: <348417.rc1804552633@nixpkgs.nixlore.dev>
In-Reply-To: <348417.rc1802078457@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.rc1802078457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1804552633
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3804,6 +3804,13 @@
>      githubId = 98980;
>      name = "Chmouel Boudjnah";
>    };
> +  chn = {

I'm pretty sure the convention should be `maintainers: add chn` but I could be wrong, please correct me @eljamm
