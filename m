From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at unstable-2023-11-25
Date: Tue, 18 Mar 2025 20:50:46 +0000
Message-ID: <386169.rc2001988505@nixpkgs.nixlore.dev>
In-Reply-To: <386169.patch.e41382f92d99@nixpkgs.nixlore.dev>
References: <386169@nixpkgs.nixlore.dev> <386169.patch.e41382f92d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386169#discussion_r2001988505
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonApplication {
> +  pname = "git-of-theseus";
> +  version = "0.3.4";

needs to be `version-unstable-date`. Same thing for PR title.
