From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Sun, 31 Mar 2024 06:06:28 +0000
Message-ID: <296361.rc1545555831@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1545505158@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1545505158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1545555831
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

Hi @wegank ,

First of all, my comment was unnecessarily rude to you, it was wrong and I am sorry for it. Lesson learned, wait and think before putting finger to keyboard.

It has been a while since I've read contributing guide and this is perhaps good reminder to do it again.

Coming back, and I really mean this with respect, that I've had such tiny, most definitely automated review comments in past, although never from you. I understand it is more work, but above reason with link to contributing guide would have been much much better, as it tells me why something is being asked of me, and help understand it wasn't just somebody being pedantic.

Ultimately, as with nixfmt, I sincerely think things, in grand scheme of things, should be automated. I was very relieved to not have to live through formatting comments, and a fix like current one can be trivially performed via a linter. If you have a preferred one, can you please link me to it so I can be more careful from next time onwards?

P.S.: Thanks for merging, I'll be sure to fix this in next commit.
