From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit-queue: init at 0.0.1
Date: Tue, 07 Nov 2023 11:26:24 +0000
Message-ID: <265922.rc1384772097@nixpkgs.nixlore.dev>
In-Reply-To: <265922.rc1384610347@nixpkgs.nixlore.dev>
References: <265922@nixpkgs.nixlore.dev> <265922.rc1384610347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265922#discussion_r1384772097
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerrit-queue/package.nix b/pkgs/by-name/ge/gerrit-queue/package.nix
> @@ -0,0 +1,25 @@
> +{ buildGoModule
> +, lib
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule {
> +  pname = "gerrit-queue";
> +  version = "unstable-2023-10-20";

There's some more things I'd like to address before cutting a release, like cleaning up the whole log/web interface story. I'd put it not in the critical path for the package recipe.
