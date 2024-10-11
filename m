From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Fri, 11 Oct 2024 10:51:47 +0000
Message-ID: <347805.c2407152831@nixpkgs.nixlore.dev>
In-Reply-To: <347805@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#issuecomment-2407152831
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I need other maintainers guidance on this. I don't see a reason why nixpkgs should follow flakes from the wild, but I might be wrong. For now it follows consistent logic of all other NixOS package-specific services. Anyway why would anyone use both at the same time?

There's no need to care about what other repos do. `services.zapret` is appropriate.
