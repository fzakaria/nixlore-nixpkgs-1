From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Sun, 31 Mar 2024 15:11:26 +0000
Message-ID: <296361.rc1545716777@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1545505158@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1545505158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1545716777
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

> I understand it is more work, but above reason with link to contributing guide would have been much much better, as it tells me why something is being asked of me, and help understand it wasn't just somebody being pedantic.

I'll keep that in mind, thanks.

> If you have a preferred one, can you please link me to it so I can be more careful from next time onwards?

I don't use any Nix linters, except perhaps nil which does give some lints for my own PRs, so I can't help you there...
