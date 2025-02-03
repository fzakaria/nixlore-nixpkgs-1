From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Mon, 03 Feb 2025 08:36:33 +0000
Message-ID: <376988.c2630287435@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2630287435
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, [this line](https://github.com/NixOS/nixpkgs/blob/434e36ab91be1454bcd4854878d683aaf50633f5/pkgs/top-level/default.nix#L51) seems to be problematic, causing a build failure, when run(not sure if that's a right word as a non-native and not knowing much about Nix) by `darwin-rebuild`. If I comment it out or checkout into the previous commit, the issue goes away.

It could very well be that out-of-nixpkgs projects need adjustments, too. I don't specifically know about nix-darwin. @emilazy could you have a look?
