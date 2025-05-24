From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-get-all: init at 1.4.1
Date: Sat, 24 May 2025 22:04:30 +0000
Message-ID: <409704.rc2105971441@nixpkgs.nixlore.dev>
In-Reply-To: <409704.rc2105896870@nixpkgs.nixlore.dev>
References: <409704@nixpkgs.nixlore.dev> <409704.rc2105896870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409704#discussion_r2105971441
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-get-all/package.nix b/pkgs/by-name/ku/kubectl-get-all/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "kubectl-get-all";
> +  version = "1.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "stackitcloud";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-fVe9PY5MFX6Yc31dLi6C1bXZ39Em+Piq4EWoQce8srY=";

I've set `tag` and `hash` now, but why should the repo get hard-coded?
