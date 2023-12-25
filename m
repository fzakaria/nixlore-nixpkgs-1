From: "Quintasan" <Quintasan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micro: init at 2.0.13
Date: Mon, 25 Dec 2023 17:32:22 +0000
Message-ID: <276746.rc1436131440@nixpkgs.nixlore.dev>
In-Reply-To: <276746.patch.f7dada90d0de@nixpkgs.nixlore.dev>
References: <276746@nixpkgs.nixlore.dev> <276746.patch.f7dada90d0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276746#discussion_r1436131440
X-GitHub-Login: Quintasan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
> @@ -0,0 +1,23 @@
> +{lib}:
> +
> +micro = buildGoModule rec {
> +  pname = "micro";
> +  version = "2.0.13";
> +
> +  src = fetchFromGitHub {

I'm quite confused because https://nixos.org/manual/nixpkgs/stable/#sec-language-go says to put `hash = "sha256-something";` but it built just fine without it. What am I doing wrong?
