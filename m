From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at latest
Date: Thu, 26 Jun 2025 06:30:02 +0000
Message-ID: <420119.rc2168255528@nixpkgs.nixlore.dev>
In-Reply-To: <420119.patch.15a2509ee3b3@nixpkgs.nixlore.dev>
References: <420119@nixpkgs.nixlore.dev> <420119.patch.15a2509ee3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420119#discussion_r2168255528
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  fetchFromGitHub,
> +  fetchNpmDeps,
> +  nodejs,
> +  git,
> +}:
> +buildNpmPackage rec {
> +  pname = "gemini-cli";
> +  version = "latest";

Even tho it's a duplicate, a note for the future: if you use commits outside of versions, format the package version like `VERSION-unstable-DATE`, where VERSION is the latest version (or 0, of none) and DATE is the commit's date
