From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit-queue: init at 0.0.1
Date: Tue, 07 Nov 2023 09:22:43 +0000
Message-ID: <265922.rc1384610347@nixpkgs.nixlore.dev>
In-Reply-To: <265922.patch.c6e3fa39f28d@nixpkgs.nixlore.dev>
References: <265922@nixpkgs.nixlore.dev> <265922.patch.c6e3fa39f28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265922#discussion_r1384610347
X-GitHub-Login: zimbatm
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

If it's good enough to be packaged, how about cutting a release as well?
