From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espup: 0.14.1 -> 0.15.0
Date: Fri, 11 Apr 2025 17:24:31 +0000
Message-ID: <397517.rc2039981233@nixpkgs.nixlore.dev>
In-Reply-To: <397517.rc2036894760@nixpkgs.nixlore.dev>
References: <397517@nixpkgs.nixlore.dev> <397517.rc2036894760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397517#discussion_r2039981233
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espup/package.nix b/pkgs/by-name/es/espup/package.nix
> @@ -68,22 +66,21 @@ rustPlatform.buildRustPackage rec {
>        --zsh <($out/bin/espup completions zsh)
>    '';
> 
> -  passthru.updateScript = gitUpdater { };

Alright I'll just add it
