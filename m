From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.withPackages: relax dependency resolution
Date: Mon, 24 Jun 2024 17:06:43 +0000
Message-ID: <321750.c2187030299@nixpkgs.nixlore.dev>
In-Reply-To: <321750@nixpkgs.nixlore.dev>
References: <321750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321750#issuecomment-2187030299
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review seems good... @veprbl before merging, let's wait for confirmation that `texliveFull.withPackages (_: [ newminted ])` actually works as I'd like it to (I'll try to check it myself when I can).
