From: "markus-heinrich" <markus-heinrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Thu, 02 May 2024 18:56:10 +0000
Message-ID: <307856.rc1588168421@nixpkgs.nixlore.dev>
In-Reply-To: <307856.rc1587100530@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.rc1587100530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1588168421
X-GitHub-Login: markus-heinrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:

Sure, sounds good! I wasn't aware of `nixfmt`, thanks for the hint 🙂
