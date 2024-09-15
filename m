From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 15 Sep 2024 20:21:35 +0000
Message-ID: <339921.c2351779857@nixpkgs.nixlore.dev>
In-Reply-To: <339921@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#issuecomment-2351779857
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorporated some improvements from the duplicate pr https://github.com/NixOS/nixpkgs/pull/341927
- buildRustPackage without custom build/install step
- nvimRequireCheck (+ fixed a bug in the check hook)

It was also suggested to add updateScript (https://github.com/NixOS/nixpkgs/pull/341927#pullrequestreview-2305301232)
Experimented a bit, seemed that it doesn't actually download Cargo.lock, so decided to leave it out.

Added myself as maintainer.

Updated to the latest commit from main.

@vinnymeller, @aarnphm i'm requesting additional review, as these are not trivial changes:
[compare/5f07b177bf436029099f25a733c0a07b9faa1034..5602230077690d00815e59bcad6081ad77a124d5](https://github.com/NixOS/nixpkgs/compare/5f07b177bf436029099f25a733c0a07b9faa1034..5602230077690d00815e59bcad6081ad77a124d5)
