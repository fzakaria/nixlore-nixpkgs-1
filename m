From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] winePackages{unstable,staging}: 9.0 -> 9.2, cleanup
Date: Thu, 08 Feb 2024 08:32:39 +0000
Message-ID: <286580.c1933585536@nixpkgs.nixlore.dev>
In-Reply-To: <286580@nixpkgs.nixlore.dev>
References: <286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286580#issuecomment-1933585536
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1900641237, can we remove the `wayland` release (or at least the 8.2 sources)?

If we remove the sources so that everything is on version 9.x I think we could set `winePackages.wayland = winePackages.stable` (or another flavour) and since it's overriding `base` wayland support will be enabled anyway (where available) with the changes in this PR?
