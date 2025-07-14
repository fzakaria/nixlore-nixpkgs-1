From: "mrtrimble" <mrtrimble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polypane: init at 25.0.1
Date: Mon, 14 Jul 2025 00:36:11 +0000
Message-ID: <424933.c3067441679@nixpkgs.nixlore.dev>
In-Reply-To: <424933@nixpkgs.nixlore.dev>
References: <424933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424933#issuecomment-3067441679
X-GitHub-Login: mrtrimble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I'm a new contributor - followed the [contributor guide](https://github.com/mrtrimble/nixpkgs/blob/master/CONTRIBUTING.md), but seem to have missed some history here. 

Polypane was previously available in nixpkgs: https://github.com/NixOS/nixpkgs/commit/3179952600d9afb15beb0390a835f3c522d89ce1#diff-9cbfc8187c14ce434855e88e8664553ce37e2b2a64af042687368dc32a5ea359
(I used this file as guide for PR, seems this was a mistake.)

Polypane was removed due to an inactive maintainer:
https://github.com/NixOS/nixpkgs/blob/f68666ff27f4185b56476779146035d58bc25cdc/pkgs/top-level/aliases.nix#L1580

I'm not sure who the previously listed maintainer is or why Polypane is now listed as inactive, but I'm aware that Kilian is the maintainer and it is still actively maintained (released 25.0.1 just last week). 

I just got the latest version working on my machine and wanted to help bring it back to [nixpkgs](https://search.nixos.org/packages?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=polypane).  

I'll review things further next time before attempting to contribute, in the meantime I'll check out @emaryn's suggestions for alternatives. Thanks, closing!
