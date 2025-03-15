From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add functions setting
Date: Sat, 15 Mar 2025 04:02:11 +0000
Message-ID: <377595.c2726188255@nixpkgs.nixlore.dev>
In-Reply-To: <377595@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595#issuecomment-2726188255
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still rather new to Nix code so I wouldn't really know how to implement all that. It sounds like it would have to do some parsing of the Fish code, which seems rather elaborate and fragile.

Well, I tried to offer a simpler alternative. Instead of mapping everything related to a fish function's syntax to Nix, just have a simple list of strings that are composed entirely of normal Fish code. If you feel that's more elaborate, then I won't block this PR on what's effectively a personal preference: feel free to mark my comments as resolved.
