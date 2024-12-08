From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Fix check on darwin with CGO_ENABLED=0
Date: Sun, 08 Dec 2024 07:34:47 +0000
Message-ID: <363041.c2525465164@nixpkgs.nixlore.dev>
In-Reply-To: <363041@nixpkgs.nixlore.dev>
References: <363041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363041#issuecomment-2525465164
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current default is defined in https://github.com/NixOS/nixpkgs/pull/283548/files#diff-6cf25acd45667236eea67e32daaf809d87656cbddc216afc16b5e0a0e75cd845R115, https://github.com/NixOS/nixpkgs/commit/2dbd8d8258ac09714f974ef6f7fd665a0e1775b7#diff-c10dd644109cb883f49d3db451d07b932b56c32f2b5a013c0ad609b35a0c7953R118 and https://github.com/NixOS/nixpkgs/pull/177594
And documented it in https://github.com/NixOS/nixpkgs/pull/280816

I don't see any reasons and objections in these PRs yet.
