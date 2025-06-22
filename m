From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-ultitile: init at 1.3.0
Date: Sun, 22 Jun 2025 20:16:20 +0000
Message-ID: <419073.rc2160475601@nixpkgs.nixlore.dev>
In-Reply-To: <419073.rc2160453889@nixpkgs.nixlore.dev>
References: <419073@nixpkgs.nixlore.dev> <419073.rc2160453889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419073#discussion_r2160475601
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-ultitile/package.nix b/pkgs/by-name/ri/river-ultitile/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  version = gitRev;
> +
> +  src = fetchFromSourcehut {
> +    owner = "~midgard";
> +    repo = programName;
> +    rev = "v${gitRev}";
> +    hash = "sha256-whzJZLgd51kXOVq9YVqcADTOyGmHmwJZWzbrZGZx3Ak=";
> +  };

refactored to use `mkDerivation (finalAttrs: {` and changed pname, repo and mainProgram to not share a variable.
