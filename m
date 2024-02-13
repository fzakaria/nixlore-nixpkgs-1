From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dune_3: 3.13.1 -> 3.14.0
Date: Tue, 13 Feb 2024 14:38:47 +0000
Message-ID: <288510.c1941657489@nixpkgs.nixlore.dev>
In-Reply-To: <288510@nixpkgs.nixlore.dev>
References: <288510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288510#issuecomment-1941657489
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the tests of `dune-release` (see: https://github.com/tarides/dune-release/pull/486). It might be a good idea do disable said tests in `nixpkgs`.
