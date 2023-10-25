From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _0xproto: init at 1.300
Date: Wed, 25 Oct 2023 16:05:00 +0000
Message-ID: <263351.c1779604858@nixpkgs.nixlore.dev>
In-Reply-To: <263351@nixpkgs.nixlore.dev>
References: <263351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263351#issuecomment-1779604858
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I like the creative solution, I think we need to follow conventions as close as possible to stay consistent.

It seems like most packages use an underscore before their name on import and commit, and the normal number in the `pname`.

https://github.com/NixOS/nixpkgs/blob/c0c78361164a6601c8c0ce0b8560891f42c053f0/pkgs/top-level/all-packages.nix#L1463-L1479

Examples of commits: af484128b9fb0, 0ad3568114382
