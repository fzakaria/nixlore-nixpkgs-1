From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Omf fixups
Date: Sun, 26 Nov 2023 21:32:28 +0000
Message-ID: <269493.rc1405480751@nixpkgs.nixlore.dev>
In-Reply-To: <269493.patch.2c2ee2e2bab5@nixpkgs.nixlore.dev>
References: <269493@nixpkgs.nixlore.dev> <269493.patch.2c2ee2e2bab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269493#discussion_r1405480751
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11539,8 +11539,6 @@ with pkgs;
>  
>    oh-my-posh = callPackage ../development/tools/oh-my-posh { };
>  
> -  oh-my-zsh = callPackage ../shells/zsh/oh-my-zsh { };
> -

This unrelated top-level attribute was removed.
