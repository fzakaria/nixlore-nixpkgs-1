From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: init at latest
Date: Thu, 26 Jun 2025 07:41:07 +0000
Message-ID: <420119.rc2168409576@nixpkgs.nixlore.dev>
In-Reply-To: <420119.rc2168255528@nixpkgs.nixlore.dev>
References: <420119@nixpkgs.nixlore.dev> <420119.rc2168255528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420119#discussion_r2168409576
X-GitHub-Login: vinnymeller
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

readme docs on versioning are here for reference: https://github.com/NixOS/nixpkgs/blob/b598273a40453dbb7933b1b353063466066f213d/pkgs/README.md#versioning
