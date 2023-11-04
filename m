From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 14:57:15 +0000
Message-ID: <265358.r1713798736@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#pullrequestreview-1713798736
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we really must have the RT prio as part of the sway module, the alternative approach (not relying on capabilities) is more predictable.

However, do we really need to have this as part of the sway module? Or is that discussion out of scope? My concern is no matter how this is implemented, this is leaking additional "permissions" (for lack of better term)  to arbitrary programs.
