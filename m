From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgterm: init at 1.7b2
Date: Fri, 22 Mar 2024 21:55:48 +0000
Message-ID: <298167.rc1536262452@nixpkgs.nixlore.dev>
In-Reply-To: <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
References: <298167@nixpkgs.nixlore.dev> <298167.patch.2ee752e3f777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298167#discussion_r1536262452
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgterm/package.nix b/pkgs/by-name/cg/cgterm/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, SDL
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "cg-term";
> +  version = "unstable-2016-02-25";

Looks like it's [1.7b2.](https://github.com/MagerValp/CGTerm/commit/01e35d64c29bccee52211b0afc66035a10e4792a)
