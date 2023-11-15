From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extest: init at 1.0.1
Date: Wed, 15 Nov 2023 16:06:50 +0000
Message-ID: <265515.rc1394426157@nixpkgs.nixlore.dev>
In-Reply-To: <265515.patch.d5000301f570@nixpkgs.nixlore.dev>
References: <265515@nixpkgs.nixlore.dev> <265515.patch.d5000301f570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265515#discussion_r1394426157
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extest/package.nix b/pkgs/by-name/ex/extest/package.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv

I think this can be removed. I don't see it used anywhere
