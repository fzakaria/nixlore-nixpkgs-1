From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Fri, 12 Jan 2024 01:45:17 +0000
Message-ID: <280382.rc1449678868@nixpkgs.nixlore.dev>
In-Reply-To: <280382.rc1449555603@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev> <280382.rc1449555603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#discussion_r1449678868
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-together/default.nix b/pkgs/applications/version-management/git-together/default.nix
> @@ -0,0 +1,31 @@
> +{ pkgs, lib, stdenv, fetchFromGitHub, rustPlatform, openssl, Security }:

> Will do! I've been using `nixfmt` on save. Is there a different nixfmt config I can use to match nixpkgs?

I'm not sure, need to search about.
