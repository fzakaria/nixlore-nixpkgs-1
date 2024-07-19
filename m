From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tartube: replace youtube-dl with yt-dlp
Date: Fri, 19 Jul 2024 17:28:46 +0000
Message-ID: <328432.r2188769197@nixpkgs.nixlore.dev>
In-Reply-To: <328432@nixpkgs.nixlore.dev>
References: <328432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328432#pullrequestreview-2188769197
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should then move `tartube-yt-dlp` to `aliases.nix` as it's now redundant. In any case its override must be changed as this breaks it.
