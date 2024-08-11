From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Added option to disable the Wayland wrapper
Date: Sun, 11 Aug 2024 13:48:26 +0000
Message-ID: <333906.r2231821356@nixpkgs.nixlore.dev>
In-Reply-To: <333906@nixpkgs.nixlore.dev>
References: <333906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333906#pullrequestreview-2231821356
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is unnecssary because those flags are locked behind _two_ different envvars, NIXOS_OZONE_WL and WAYLAND_DISPLAY, and I would be shocked if both are set in an X session.

(Also for future reference, we don't use "conventional commits", please refer to our contributing guide or previous PRs for the format.)
