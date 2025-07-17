From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] libxml2: add patch for 5 CVEs
Date: Thu, 17 Jul 2025 07:47:36 +0000
Message-ID: <425246.r3028334020@nixpkgs.nixlore.dev>
In-Reply-To: <425246@nixpkgs.nixlore.dev>
References: <425246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425246#pullrequestreview-3028334020
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`libxml2` does build, all the patches apply (and are the same as upstream with only minor tweaks), and i don't know of any unfixed public CVE not resolved by this. Thank you for the amazing work!

I'll request Alyssas review on this too, hoping to get some insight whether we should try to pick https://github.com/NixOS/nixpkgs/blob/62e0f05ede1da0d54515d4ea8ce9c733f12d9f08/pkgs/development/libraries/libxml2/default.nix#L58-L63 too and what to do about the cherry-pick check.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
