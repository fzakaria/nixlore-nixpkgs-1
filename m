From: "jasonboukheir" <jasonboukheir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Mon, 03 Feb 2025 19:00:26 +0000
Message-ID: <376988.c2631817855@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2631817855
X-GitHub-Login: jasonboukheir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther Hi, [this line](https://github.com/NixOS/nixpkgs/blob/434e36ab91be1454bcd4854878d683aaf50633f5/pkgs/top-level/default.nix#L51) seems to be problematic, causing a build failure, when run(not sure if that's a right word as a non-native and not knowing much about Nix) by `darwin-rebuild`. If I comment it out or checkout into the previous commit, the issue goes away. I don't really know much about Nix and since this is my first time trying `nix-darwin`, I'm not sure if it's my skill issue or not. When I get back home from work and if you don't mind, I'd like to try building a minimal repro repository using GitHub Actions.

I'm running into probably the same issue. I'm replying to add some additional context. Stack trace: https://gist.github.com/jasonboukheir/d9b399354c63319a9a70bddc29ec1c6e
