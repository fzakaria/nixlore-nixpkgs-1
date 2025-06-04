From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odoorpc: init at 0.10.1
Date: Wed, 04 Jun 2025 11:07:40 +0000
Message-ID: <375506.c2939605121@nixpkgs.nixlore.dev>
In-Reply-To: <375506@nixpkgs.nixlore.dev>
References: <375506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375506#issuecomment-2939605121
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8 It's best to recommend people to use the command CI shows, which is either one of these:
- `nix-shell --run treefmt`
- `nix develop --command treefmt`
- `nix fmt`

@yajo Running any above command will fix the CI failure
