From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espup: 0.14.1 -> 0.15.0
Date: Thu, 10 Apr 2025 10:08:03 +0000
Message-ID: <397517.rc2037000492@nixpkgs.nixlore.dev>
In-Reply-To: <397517.rc2036894760@nixpkgs.nixlore.dev>
References: <397517@nixpkgs.nixlore.dev> <397517.rc2036894760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397517#discussion_r2037000492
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

It is, it looks like the bot updated this package just fine in it's previous state <https://github.com/NixOS/nixpkgs/commit/0e161e41dfa12b434d1ba27e5715ea09391bd0b1>
