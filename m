From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There is no tag 24.11
Date: Mon, 06 Jan 2025 22:48:16 +0000
Message-ID: <365885.c2574060686@nixpkgs.nixlore.dev>
In-Reply-To: <365885@nixpkgs.nixlore.dev>
References: <365885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365885#issuecomment-2574060686
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For flake inputs, a version was referenced simply by the release:
> 
> > { inputs = { nixpkgs.url = "github:nixos/nixpkgs/24.05"; ... }; }

That assumption is wrong. This makes you depend on the branch-off point of 24.05 which is the revision of master/nixos-unstable just before the nixos-24.05 branch was created. It never received updates of any kind because it's a fixed point in history. It was never intended to be used on actual systems. 

The fact that you were confused by this should tell why the name was changed.

> The latter is confusing if the user is using nix on a non-nixos system, and the former is ... odd. In either case, I would suggest adding this to the release notes and also to flake documentation.

This has nothing to do with flakes. The channels are documented here for instance: https://nixos.org/manual/nixos/stable/#sec-upgrading

Please open a separate issue if you think this documentation is insufficient. This one is ostensibly about something entirely else.
