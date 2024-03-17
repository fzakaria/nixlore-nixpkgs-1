From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-kde: 0.2.4 -> 0.2.6
Date: Sun, 17 Mar 2024 15:01:53 +0000
Message-ID: <296564.r1941497607@nixpkgs.nixlore.dev>
In-Reply-To: <296564@nixpkgs.nixlore.dev>
References: <296564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296564#pullrequestreview-1941497607
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm pretty sure there's another PR that also does this, but instead of patching it uses a much more radical approach of stubbing out all the tools the installer currently requires but don't actually make sense in a Nix build environment (e.g. wget). I'm hesitant to mark this as an exact duplicate though as there are merits to either approach.

Found it: #294507, though it seems to be still based on 0.2.4
