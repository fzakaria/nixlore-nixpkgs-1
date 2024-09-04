From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump unl0kr to version 2.0.3
Date: Wed, 04 Sep 2024 22:17:04 +0000
Message-ID: <339575.c2330248892@nixpkgs.nixlore.dev>
In-Reply-To: <339575@nixpkgs.nixlore.dev>
References: <339575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339575#issuecomment-2330248892
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after some testing I have come to the conclusion it's amdgpu ruining it. This doesn't happen on my machine (v2.0.0) but I had the same issue on Jovian-NixOS (the hardware in question being the Steam Deck, which had the same problems I'm experiencing now, in v2.0.0 presumably). I'll also do some changes to the systemd service for customisability, although I'm unsure if it'll be compatible with all bootloaders.
