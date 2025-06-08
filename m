From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmware-horizon-client: 2406 -> 2503, rename to omnissa-horizon-client
Date: Sun, 08 Jun 2025 08:17:48 +0000
Message-ID: <401532.c2953725119@nixpkgs.nixlore.dev>
In-Reply-To: <401532@nixpkgs.nixlore.dev>
References: <401532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401532#issuecomment-2953725119
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fyi, maybe you're already aware, similar work has been done in the following PR, but it seems that work has been stalled: https://github.com/NixOS/nixpkgs/pull/377554. Personally I use this package almost daily so hopefully I can be of some help to move your PR forward. Some points:
- Release notes are missing
- The `top-level/aliases.nix` warning seems pretty neat. Nicer than keeping around the vmware-horizon-client files, just for throwing a warning, like in the other PR.

Other than that the changes seem pretty minimal. Looks good to me.
