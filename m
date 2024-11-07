From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix compiling with clang
Date: Thu, 07 Nov 2024 03:26:09 +0000
Message-ID: <348676.c2461242970@nixpkgs.nixlore.dev>
In-Reply-To: <348676@nixpkgs.nixlore.dev>
References: <348676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348676#issuecomment-2461242970
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the fix by upstream https://github.com/autotools-mirror/gettext/commit/cb2c1486336462c8180f487221181ee798b0e73e

It's in 22.5 and we're at 21.1
https://github.com/NixOS/nixpkgs/pull/279197
