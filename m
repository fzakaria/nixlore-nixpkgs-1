From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga-cli: init at 0.4.0
Date: Wed, 08 May 2024 20:00:53 +0000
Message-ID: <310184.rc1594561606@nixpkgs.nixlore.dev>
In-Reply-To: <310184.rc1594535219@nixpkgs.nixlore.dev>
References: <310184@nixpkgs.nixlore.dev> <310184.rc1594535219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310184#discussion_r1594561606
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga-cli/package.nix b/pkgs/by-name/op/openfga-cli/package.nix
> @@ -0,0 +1,49 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +}:

Thanks, I missed that one, I was still using nixpkgs-fmt
