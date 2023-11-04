From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/sway: add enableRealtime option"
Date: Sat, 04 Nov 2023 18:17:48 +0000
Message-ID: <263206.c1793512633@nixpkgs.nixlore.dev>
In-Reply-To: <263206@nixpkgs.nixlore.dev>
References: <263206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263206#issuecomment-1793512633
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will say, this was probably the most noticeable difference coming to NixOS from Arch, the lack of the `cap_sys_nice` capability on NixOS resulted in a noticeable perf drop in sway. (This capability is given on Arch in their official package.)

However, as is it doesn't work very well for us, and I agree with its removal for now until we get a better solution in place.
