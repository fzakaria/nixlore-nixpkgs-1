From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Fri, 13 Jun 2025 19:29:05 +0000
Message-ID: <409698.c2971424789@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-2971424789
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's time for a final bit of polish after you disable those two tests. 

Kindly squash and rebase your commits into a tidy sequence. It will look something like this:

1. [duckdb: move deriviation to newer dependency specification fields ](https://github.com/NixOS/nixpkgs/pull/409698/commits/38894ce9b9c2f4de0c013791157fa81d4ee5f48c) contains everything prior to the version bump.
2. [~~python3pkgs~~python3Packages.pytest-reraise: init at 2.1.2]
(https://github.com/NixOS/nixpkgs/pull/409698/commits/f2a221102f42f8cfc50ca88000b6a2ea2f7256f0)
3. [~~python3.pkgs~~python3Packages.pytest-reraise: init at 2.1.2](https://github.com/NixOS/nixpkgs/pull/409698/commits/f2a221102f42f8cfc50ca88000b6a2ea2f7256f0) contains the version bump and the subsequent fixes.
