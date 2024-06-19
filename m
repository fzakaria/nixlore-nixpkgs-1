From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.2 -> 4.0
Date: Wed, 19 Jun 2024 10:08:35 +0000
Message-ID: <281660.c2178294448@nixpkgs.nixlore.dev>
In-Reply-To: <281660@nixpkgs.nixlore.dev>
References: <281660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281660#issuecomment-2178294448
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.0.1 fails to build, because of a cyclic loop between outputs. Can you look into that?

```
failed: error: cycle detected in build of '/nix/store/1mnlczj1kz9qb5dcag8l6fix9srncdfs-audit-4.0.1.drv' in the references of output 'bin' from output 'out'
