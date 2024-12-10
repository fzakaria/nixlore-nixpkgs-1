From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Tue, 10 Dec 2024 12:10:17 +0000
Message-ID: <358647.rc1877985039@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc1874818547@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc1874818547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1877985039
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-dls/package.nix b/pkgs/by-name/fa/fastapi-dls/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  inherit version;
> +  pyproject = false;
> +
> +  src = fetchFromGitLab {
> +    domain = "git.collinwebdesigns.de";
> +    owner = "oscar.krause";
> +    repo = "fastapi-dls";
> +    rev = "refs/tags/${version}";

Actually I just rebased to HEAD and it is now not building. `fetchFromGitLab` doesn't support it 😂 Only `fetchgit{,hub}` support this in cb9f9a1e5a51a87d59b373db7016cee1608debd5
