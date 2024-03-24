From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Sun, 24 Mar 2024 21:46:35 +0000
Message-ID: <298449.rc1536918157@nixpkgs.nixlore.dev>
In-Reply-To: <298449.patch.feb95b45f0f8@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev> <298449.patch.feb95b45f0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#discussion_r1536918157
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myanon/package.nix b/pkgs/by-name/my/myanon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +, bison
> +}:
> +
> +stdenv.mkDerivation rec {
> +  src = fetchFromGitHub {
> +    owner = "ppomes";
> +    repo = "myanon";
> +    rev = "4d67c0a3da59dc5b8ccf77f82405fd370e0d1cc5";

Why not using the tag here?
