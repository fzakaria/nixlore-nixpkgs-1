From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ofborg failling due to missing `cxxabi`
Date: Sun, 21 Apr 2024 04:55:01 +0000
Message-ID: <305610.c2067904302@nixpkgs.nixlore.dev>
In-Reply-To: <305610@nixpkgs.nixlore.dev>
References: <305610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305610#issuecomment-2067904302
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcxxabi was removed by https://github.com/NixOS/nixpkgs/pull/292043 in march and merged into the libcxx derivation. this is the second commit which broke eval that i'm aware of.
