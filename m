From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Bring back feature detection based on enabled drivers
Date: Mon, 08 Jul 2024 07:14:34 +0000
Message-ID: <325449.c2213213964@nixpkgs.nixlore.dev>
In-Reply-To: <325449@nixpkgs.nixlore.dev>
References: <325449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325449#issuecomment-2213213964
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is used by `nixos-apple-silicon` here: https://github.com/tpwrules/nixos-apple-silicon/blob/main/apple-silicon-support/packages/mesa-asahi-edge/default.nix

I mean I can change the package there to enable the `asahi` driver differently.
