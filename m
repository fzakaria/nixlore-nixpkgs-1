From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at unstable-2023-11-25
Date: Sun, 30 Mar 2025 07:59:56 +0000
Message-ID: <386169.rc2020091633@nixpkgs.nixlore.dev>
In-Reply-To: <386169.rc2001988505@nixpkgs.nixlore.dev>
References: <386169@nixpkgs.nixlore.dev> <386169.rc2001988505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386169#discussion_r2020091633
X-GitHub-Login: ofalvai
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

Whoops, thank you for flagging. Fixed it
