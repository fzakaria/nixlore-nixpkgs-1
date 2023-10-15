From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: 1.3.1 -> 1.3.2
Date: Sun, 15 Oct 2023 21:07:07 +0000
Message-ID: <261277.c1763504076@nixpkgs.nixlore.dev>
In-Reply-To: <261277@nixpkgs.nixlore.dev>
References: <261277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261277#issuecomment-1763504076
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minor update. upstream refactored libnyquist into a submodule, hence the change to the fetchgit options. long-term I might want to split this out into its own nix package, but I'm not immediately sure how to make that play nice with CMake, and it seems likely to cause confusion given that Audacity also has a libnyquist (though they haven't chosen to do this refactoring - Tenacity is a full fork with its own ideas for the future of the project).
