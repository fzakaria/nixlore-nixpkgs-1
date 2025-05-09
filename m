From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 15:40:25 +0000
Message-ID: <386857.c2867033600@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2867033600
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One question is: should there be code in the package that distinguishes between NixOS and non-NixOS. Would `steam-run` work correctly on non-NixOS?
> 
> Another question is: If we want to distinguish between NixOS and non-NixOS, should the upstream application try to handle it itself. IMO: NixOS specific code should be coming straight from patches provided by nixpkgs, upstream should not have to worry about it.

@TomaSajt `steam-run` is NixOS-specific.
I do agree that upstream should not need NixOS-specific code, but they already had some NixOS-specific code anyway so I submitted the patches upstream.
