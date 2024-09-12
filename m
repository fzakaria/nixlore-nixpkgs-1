From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`
Date: Thu, 12 Sep 2024 20:10:54 +0000
Message-ID: <341407.c2347150398@nixpkgs.nixlore.dev>
In-Reply-To: <341407@nixpkgs.nixlore.dev>
References: <341407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341407#issuecomment-2347150398
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redid the commands with `--fixed-strings` and did `"inherit (stdenv) is" -> "inherit (stdenv.hostPlatform) is"`

Also did `clangStdenv` and `gccStdenv`
