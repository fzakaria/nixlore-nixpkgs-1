From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Netdata make package upstream aligned
Date: Sun, 13 Jul 2025 20:04:05 +0000
Message-ID: <424414.rc2203509440@nixpkgs.nixlore.dev>
In-Reply-To: <424414.rc2202039943@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev> <424414.rc2202039943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414#discussion_r2203509440
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -334,21 +336,28 @@ in
>          config.environment.etc."netdata/netdata.conf".source
>          config.environment.etc."netdata/conf.d".source
>        ];
> +      script = lib.concatLines [

@rhoriguchi I will rebase/drop the other commits as it gets merged - otherwise this PR would need refactoring afterwards. Please discard the first commit.

Thank you for testing.
