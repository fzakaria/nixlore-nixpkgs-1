From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nickel
Date: Mon, 20 Nov 2023 20:51:29 +0000
Message-ID: <268777.c1819785315@nixpkgs.nixlore.dev>
In-Reply-To: <268777@nixpkgs.nixlore.dev>
References: <268777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268777#issuecomment-1819785315
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kinda seems like it's failing to link with `libcxx`? Possible caused by the upgrade to LLVM 16 that was merged about the same time? https://github.com/NixOS/nixpkgs/pull/241692
