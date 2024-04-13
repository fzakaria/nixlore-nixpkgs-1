From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: rename quake binary to ironwail.
Date: Sat, 13 Apr 2024 14:29:19 +0000
Message-ID: <303344.c2053662559@nixpkgs.nixlore.dev>
In-Reply-To: <303344@nixpkgs.nixlore.dev>
References: <303344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303344#issuecomment-2053662559
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't tested with `nix run .#ironwail`, and the `meta.mainProgram` attribute was incorrectly still `quake`. I've renamed that now as well.
