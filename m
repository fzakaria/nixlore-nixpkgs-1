From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add shellstorm qt
Date: Sun, 10 Nov 2024 19:55:38 +0000
Message-ID: <330121.rc1835770144@nixpkgs.nixlore.dev>
In-Reply-To: <330121.patch.283b20e6ec16@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev> <330121.patch.283b20e6ec16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121#discussion_r1835770144
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "shellstorm-qt";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "algoatson";
> +    repo = "shellstorm-qt";
> +    rev = "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
> +    sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";

Hash doesn't match
