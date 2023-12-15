From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-red_service: revert package name to nodePackages.node-red
Date: Fri, 15 Dec 2023 13:12:33 +0000
Message-ID: <272022.c1857862527@nixpkgs.nixlore.dev>
In-Reply-To: <272022@nixpkgs.nixlore.dev>
References: <272022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272022#issuecomment-1857862527
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you test you (@chewblacka and @wegank) test this?
> 
> This is still broken and could have been caught by simply evalling/building the node-red nixos VM test (`nix-build -A nixosTests.node-red`).
> 
> Proper fix in #274315.

Apologies!
