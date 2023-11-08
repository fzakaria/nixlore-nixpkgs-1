From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit-queue: init at 0.0.1
Date: Wed, 08 Nov 2023 10:36:22 +0000
Message-ID: <265922.rc1386413649@nixpkgs.nixlore.dev>
In-Reply-To: <265922.rc1384610347@nixpkgs.nixlore.dev>
References: <265922@nixpkgs.nixlore.dev> <265922.rc1384610347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265922#discussion_r1386413649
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

I applied some small fixes in https://github.com/flokli/gerrit-queue/pull/16, and tagged a v0.0.1. PTAL.
