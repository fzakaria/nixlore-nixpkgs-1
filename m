From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: 5.0.9 -> 7.0.1
Date: Sun, 04 May 2025 02:21:12 +0000
Message-ID: <384343.c2848915797@nixpkgs.nixlore.dev>
In-Reply-To: <384343@nixpkgs.nixlore.dev>
References: <384343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384343#issuecomment-2848915797
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lab-8916100448256 Thanks for the heads-up! Since https://github.com/NixOS/nixpkgs/pull/394598 has been merged, we should first rename `ocis` to `ocis_5` to align with the binary package, and then create a new `ocis_7` package. I'll review and test this PR as soon as possible.

We'll also need to implement the NixOS module changes discussed in https://github.com/NixOS/nixpkgs/pull/388222, but that can be addressed in a separate PR.
