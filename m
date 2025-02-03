From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Mon, 03 Feb 2025 09:40:23 +0000
Message-ID: <376988.c2630431691@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2630431691
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `chaotic-nyx` (@PedroHLC) does something similar here that also trips that assert:
https://github.com/chaotic-cx/nyx/blob/894d1db77131a4a449d1993c7ba314ee15dd4e36/shared/make-microarch.nix#L23-L31
