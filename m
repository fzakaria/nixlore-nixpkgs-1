From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix tailscale ssh
Date: Sun, 19 May 2024 13:34:22 +0000
Message-ID: <311176.c2119240764@nixpkgs.nixlore.dev>
In-Reply-To: <311176@nixpkgs.nixlore.dev>
References: <311176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311176#issuecomment-2119240764
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We: Nixpkgs - There have been several ways that we've broken the tailscale package and module lately - including this. We should move back to a stable point and then only start making changes _if they're going to be well tested first_.
