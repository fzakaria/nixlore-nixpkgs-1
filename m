From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbf: fix build on Darwin
Date: Sun, 13 Oct 2024 07:35:42 +0000
Message-ID: <298070.c2408862926@nixpkgs.nixlore.dev>
In-Reply-To: <298070@nixpkgs.nixlore.dev>
References: <298070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298070#issuecomment-2408862926
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the original author seems unavailable, I'll merge this as is. (PR doesn't allow non-author edits so not adding the requested one)

Result of `nixpkgs-review pr 298070` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- csvkit
- csvkit.dist
- python311Packages.agate-dbf
- python311Packages.agate-dbf.dist
- python311Packages.dbf
- python311Packages.dbf.dist
- python312Packages.agate-dbf
- python312Packages.agate-dbf.dist
- python312Packages.dbf
- python312Packages.dbf.dist
