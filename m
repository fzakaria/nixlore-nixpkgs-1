From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tree-sitter: 0.25.4 -> 0.25.6, update grammars
Date: Tue, 01 Jul 2025 21:21:34 +0000
Message-ID: <414233.c3025573080@nixpkgs.nixlore.dev>
In-Reply-To: <414233@nixpkgs.nixlore.dev>
References: <414233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-3025573080
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, I might've done the conflict resolution wrong:
- I started this PR off of master (bad idea...)
- I then rebased to staging
- I saw 3 `cargoHash` values in the conflict markers and chose the wrong one, you can see in the [diff of this PR](https://github.com/NixOS/nixpkgs/pull/414233.patch) that it was left unchanged.

My bad. I'm sorry for messing up. Fixing it right now. Might take a while because I want to reproduce the build and make sure I'm correct this time.
