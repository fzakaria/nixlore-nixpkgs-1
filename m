From: "LemmusLemmus" <LemmusLemmus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 3.2.14 -> 4.5.0
Date: Tue, 04 Jun 2024 18:49:35 +0000
Message-ID: <316708.c2148189750@nixpkgs.nixlore.dev>
In-Reply-To: <316708@nixpkgs.nixlore.dev>
References: <316708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316708#issuecomment-2148189750
X-GitHub-Login: LemmusLemmus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work!

There is also this open pull request that intends to replace tuxedo-keyboard with tuxedo-drivers: #293017. I guess you can compare your implementation with theirs?

Either way, once this has been merged, would it make sense to enable the package by default in [nixos-hardware](https://github.com/NixOS/nixos-hardware/tree/master/tuxedo)?
