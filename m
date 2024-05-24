From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jdk: misc cleanup
Date: Fri, 24 May 2024 21:46:00 +0000
Message-ID: <314380.rc1614058601@nixpkgs.nixlore.dev>
In-Reply-To: <314380.rc1614056012@nixpkgs.nixlore.dev>
References: <314380@nixpkgs.nixlore.dev> <314380.rc1614056012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314380#discussion_r1614058601
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/17.nix b/pkgs/development/compilers/corretto/17.nix
> @@ -1,5 +1,5 @@
> -{ corretto17
> -, fetchFromGitHub
> +{ fetchFromGitHub
> +, fetchurl

Oop, that one slipped by me as I was resolving the merge conflict.
