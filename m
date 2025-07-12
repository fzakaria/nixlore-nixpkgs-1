From: "jreilly75" <jreilly75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: Update and revamp module
Date: Sat, 12 Jul 2025 16:12:34 +0000
Message-ID: <363074.c3065763097@nixpkgs.nixlore.dev>
In-Reply-To: <363074@nixpkgs.nixlore.dev>
References: <363074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363074#issuecomment-3065763097
X-GitHub-Login: jreilly75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a thought from a nixos n00b.  `extraFiles` at the root doesn't seem right to me since it's part of the dynamic config.  Also the name is odd, maybe it fits into the standard though.

P.S. in the section "And when defining an extraFile" it says `services.cone` when I think you mean `services.traefik`.
