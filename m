From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 1.4.1 -> 2.0.1
Date: Tue, 10 Jun 2025 14:18:42 +0000
Message-ID: <415527.rc2138035478@nixpkgs.nixlore.dev>
In-Reply-To: <415527.patch.9525316eea8e@nixpkgs.nixlore.dev>
References: <415527@nixpkgs.nixlore.dev> <415527.patch.9525316eea8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415527#discussion_r2138035478
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -1,29 +1,22 @@
> [...]
>    src = fetchFromGitLab {
>      domain = "framagit.org";
>      owner = "ppom";
>      repo = "reaction";
> -    rev = "v${version}";
> -    hash = "sha256-UL3ck+gejZAu/mZS3ZiZ78a2/I+OesaSRZUhHirgu9o=";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-HpnLh0JfGZsHcvDQSiKfW62QcCe/QDsVP/nGBo9x494=";

Thanks! Fixed & force-pushed.
