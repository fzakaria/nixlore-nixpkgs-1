From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Sun, 31 Mar 2024 02:50:42 +0000
Message-ID: <296361.rc1545528609@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1545505158@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1545505158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1545528609
X-GitHub-Login: wegank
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

I'm surprised to read this at 4 am in my time zone, I just got off my bed to say that I'm not a bot, my suggestion isn't automated, and the comment is part of a review following [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), if you look for "Functions should list their expected arguments as precisely as possible". I'm sorry if that wasn't clear.

Anyway, I don't want you to close the PR, so I'll merge it, and you're free to make the change in a PR or not afterwards.
