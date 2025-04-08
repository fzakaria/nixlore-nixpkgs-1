From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Tue, 08 Apr 2025 00:36:37 +0000
Message-ID: <396751.c2784936681@nixpkgs.nixlore.dev>
In-Reply-To: <396751@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#issuecomment-2784936681
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should. I'm split on it, because it's been the default for a while. On the other hand, it spews errors every time I try to use it, so I turn it off (e.g. here: https://github.com/numinit/nixpkcs/blob/master/flake.nix#L410)

Also, according to the above testing with nixpkcs, turns out it's probably just been broken since before I maintained it, since that patch was against 1.9.0...
