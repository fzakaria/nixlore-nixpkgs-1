From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tartube: replace youtube-dl with yt-dlp
Date: Wed, 24 Jul 2024 22:17:37 +0000
Message-ID: <328432.c2248990357@nixpkgs.nixlore.dev>
In-Reply-To: <328432@nixpkgs.nixlore.dev>
References: <328432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328432#issuecomment-2248990357
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@libewa greetings !

as per @eclairevoyant comment, there is an attribute `tartube-yt-dlp` in all-packages.nix that now breaks because of this change.

please migrate `tartube-yt-dlp` to pkgs/top-level/aliases.nix
