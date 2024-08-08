From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Thu, 08 Aug 2024 17:12:41 +0000
Message-ID: <331873.r2228426119@nixpkgs.nixlore.dev>
In-Reply-To: <331873@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#pullrequestreview-2228426119
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately this stuff has a long history.

OT: I think there's still opportunity to simplify things on the NixOS "core" side.
Perhaps the normal `nixpkgs.nix` module could integrate the "read only" functionality after `system`/`crossSystem`/`localSystem` are deprecated.
Right now that's the added complexity of those legacy parameters makes that rather difficult, not impossible, but difficult and hard to review.
