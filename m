From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] winePackages{unstable,staging}: 9.0 -> 9.2, cleanup
Date: Tue, 06 Feb 2024 14:05:25 +0000
Message-ID: <286580.c1929746089@nixpkgs.nixlore.dev>
In-Reply-To: <286580@nixpkgs.nixlore.dev>
References: <286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286580#issuecomment-1929746089
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, now `wine-wayland` should be unsupported on Darwin like it was before.
Also, `x11Support` and `waylandSupport` are now set in `wine-packages.nix`.
(Note: both of them are false in `minimal`. Should `x11Support` be true even on `minimal`?)
