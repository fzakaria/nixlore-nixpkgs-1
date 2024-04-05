From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 15:15:09 +0000
Message-ID: <296134.c2040063136@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040063136
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should also be able to use non-standard feeds if they are in the nuget.config in the project that it uses.

It does use them, there are projects in nixpkgs that have non-standard feeds, e.g.: https://github.com/NixOS/nixpkgs/blob/b7382eab629a68dfec2fe55eaa88fc537090901f/pkgs/games/BeatSaberModManager/deps.nix#L5
