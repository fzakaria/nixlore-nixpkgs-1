From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piper1-gpl: init at 1.3.0
Date: Tue, 15 Jul 2025 18:43:43 +0000
Message-ID: <425484.rc2208345304@nixpkgs.nixlore.dev>
In-Reply-To: <425484.rc2208294017@nixpkgs.nixlore.dev>
References: <425484@nixpkgs.nixlore.dev> <425484.rc2208294017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425484#discussion_r2208345304
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piper1-gpl/package.nix b/pkgs/by-name/pi/piper1-gpl/package.nix
> @@ -0,0 +1,61 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +  sonic,
> +}:
> +let
> +  espeak-ng-src = fetchFromGitHub {

Nah, but I don't mind waiting.
