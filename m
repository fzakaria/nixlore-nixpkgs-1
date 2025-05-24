From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 24 May 2025 01:12:48 +0000
Message-ID: <410362.rc2105644248@nixpkgs.nixlore.dev>
In-Reply-To: <410362.patch.874f2f842953@nixpkgs.nixlore.dev>
References: <410362@nixpkgs.nixlore.dev> <410362.patch.874f2f842953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410362#discussion_r2105644248
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -3,7 +3,7 @@
>  ## Highlights {#sec-nixpkgs-release-25.11-highlights}
> 
> -- Create the first release note entry in this section!
> +- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc.

This should target rl-2505, as-per #410359, right?
