From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abb-librws: init at 0-unstable-2023-02-22
Date: Sun, 22 Jun 2025 18:45:00 +0000
Message-ID: <417825.rc2160428696@nixpkgs.nixlore.dev>
In-Reply-To: <417825@nixpkgs.nixlore.dev>
References: <417825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417825#discussion_r2160428696
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abb_librws/package.nix b/pkgs/by-name/ab/abb_librws/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  unstableGitUpdater,
> +  cmake,
> +  poco,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "abb_librws";
> +  version = "unstable-2023-02-22";

Thanks! Fixed.
