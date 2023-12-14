From: "tirimia" <tirimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-gate: init at 0.11.3
Date: Thu, 14 Dec 2023 12:36:47 +0000
Message-ID: <273562.rc1426665010@nixpkgs.nixlore.dev>
In-Reply-To: <273562.rc1426620270@nixpkgs.nixlore.dev>
References: <273562@nixpkgs.nixlore.dev> <273562.rc1426620270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273562#discussion_r1426665010
X-GitHub-Login: tirimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3399,6 +3399,8 @@ with pkgs;
>  
>    aws-env = callPackage ../tools/admin/aws-env { };
>  
> +  aws-gate = callPackage ../tools/admin/aws-gate { };

Oh, that's great to hear, will do it asap. Thank you for taking the time to review the PR 😸
