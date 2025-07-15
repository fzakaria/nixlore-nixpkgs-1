From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: make aliases supported for 2 years/4 releases
Date: Tue, 15 Jul 2025 21:20:29 +0000
Message-ID: <414656.rc2208711647@nixpkgs.nixlore.dev>
In-Reply-To: <414656.rc2207896702@nixpkgs.nixlore.dev>
References: <414656@nixpkgs.nixlore.dev> <414656.rc2207896702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414656#discussion_r2208711647
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -10,6 +10,11 @@ lib: self: super:
>  
>  # A script to convert old aliases to throws and remove old
>  # throws can be found in './maintainers/scripts/remove-old-aliases.py'.
> +# We aim to run it after each nixos release branchoff. Feel free to

I went for an ambiguous "we" due to not having put it on any release checklist yet, and instead phrasing it as an open invitation. Once merged we could open a PR to the release-manager repo, then update this text if that gets merged.

The script is too faulty to be run automatically IMO. It should be cherry-picked by a human.
