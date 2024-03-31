From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Sun, 31 Mar 2024 02:12:31 +0000
Message-ID: <296361.rc1545525253@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1545505158@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1545505158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1545525253
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  ...

@wegank pardon my insolence, but perhaps these kind of trivial automated suggestions should be part of CI, and if not, they should be made before someone has spent multiple hours on addressing thoughtful feedback made by actual humans.

Also, this comment gives no indication why this change must be made, and frankly, at this point I do not want to.

@leona-ya my simcerest apologies if not making this change is a blocker and I've wasted your time in that case, please let me know and I'll just close the PR.
