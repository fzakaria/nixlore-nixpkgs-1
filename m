From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(bats): bats-libs add pre/postinstall hook and use finalAttrs, update bats-file to 0.4.0 and add bats-detik
Date: Tue, 14 Nov 2023 22:27:51 +0000
Message-ID: <265652.rc1393387189@nixpkgs.nixlore.dev>
In-Reply-To: <265652.patch.8c747e39cc16@nixpkgs.nixlore.dev>
References: <265652@nixpkgs.nixlore.dev> <265652.patch.8c747e39cc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265652#discussion_r1393387189
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
> @@ -1,18 +1,20 @@
> [...]
>      version = "2.1.0";
>      src = fetchFromGitHub {
>        owner = "bats-core";
>        repo = "bats-assert";
> -      rev = "v${version}";
> -      sha256 = "sha256-opgyrkqTwtnn/lUjMebbLfS/3sbI2axSusWd5i/5wm4=";
> +      rev = "finalAttrs.v${version}";
> +      sha = "sha256-opgyrkqTwtnn/lUjMebbLfS/3sbI2axSusWd5i/5wm4=";

hash instead of sha
