From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Sat, 27 Jul 2024 10:59:14 +0000
Message-ID: <312629.rc1693939941@nixpkgs.nixlore.dev>
In-Reply-To: <312629.patch.1833044e6653@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.patch.1833044e6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1693939941
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2381,6 +2381,13 @@
>      githubId = 164148;
>      name = "Ben Darwin";
>    };
> +  bchmnn = {

Please separate this PR into two commits. The first one should be `maintainers: add bchmn`
