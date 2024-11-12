From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: init at 1.11.1
Date: Tue, 12 Nov 2024 14:33:36 +0000
Message-ID: <354367.c2470698585@nixpkgs.nixlore.dev>
In-Reply-To: <354367@nixpkgs.nixlore.dev>
References: <354367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354367#issuecomment-2470698585
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be easy to `passthru` the `rev` in the overridden `fetchFromGitHub`, I think. The current derivation is perfectly correct as‐is. It’d be fine if someone were to change it to be more compatible, of course, but I do think this should just be fixed in `nix-prefetch`.
