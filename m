From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espup: 0.14.1 -> 0.15.0
Date: Fri, 11 Apr 2025 17:05:56 +0000
Message-ID: <397517.rc2039946130@nixpkgs.nixlore.dev>
In-Reply-To: <397517.rc2036894760@nixpkgs.nixlore.dev>
References: <397517@nixpkgs.nixlore.dev> <397517.rc2036894760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397517#discussion_r2039946130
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

By "previous state" i meant before any update script was added.

Which the bot handled updating just fine, i could add the nix-update-script if you want.

I don't really see what adding it would change though
