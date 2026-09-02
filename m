From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headplane: allow freeformType in settings
Date: Wed, 02 Sep 2026 17:49:26 +0000
Message-ID: <555876.rc3917027157@nixpkgs.nixlore.dev>
In-Reply-To: <555876.patch.25893428d8d3@nixpkgs.nixlore.dev>
References: <555876@nixpkgs.nixlore.dev> <555876.patch.25893428d8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555876#discussion_r3917027157
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260902174926.92fIXfjADVfhUWaWXyqehG2j3OUKX7pozKphP6__GVY@z>

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix

I see there's some more stuff down here that maybe could use the same treatment.

Instead of specifying `freeformType` everywhere, would it make more sense to remove all these submodule wrappings and just make nested `mkOption`s in a single submodule?
