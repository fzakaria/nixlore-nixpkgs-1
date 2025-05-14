From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Wed, 14 May 2025 17:25:57 +0000
Message-ID: <402167.c2880999286@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2880999286
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to drop here that this now requires `mold` which isn't supported on `darwin`. I had `evcxr` in my nix manifest and was getting errors that I couldn't rebuild due to `mold`. I don't really use `evcxr` so I just removed it and the `mold` issues went away.

Ideally the usage of `mold` would be restricted to linux _or_ if it's required `evcxr` would be marked as broken on `darwin`.
