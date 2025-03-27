From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 27 Mar 2025 04:39:21 +0000
Message-ID: <393359.c2756656332@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2756656332
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've a concern that somehow has been repeatedly ignored elsewhere - are we really going to be able to do a stable NixOS release with nix 2.24.12 without nix 2.18.x available as a fallback? The 2.24.12 release has regressions compared to 2.18.x (most notably https://github.com/NixOS/nix/issues/12417) and 2.18 is no longer present on `master`, i.e., there isn't even a workaround to use 2.18 anymore on `nixos-unstable`. (The workaround would now have to be "use lix" or "use unstable nix and hope for no regressions".)

EDIT (by @leona-ya): Discussion happens in #377844
