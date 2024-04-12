From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Fri, 12 Apr 2024 12:21:11 +0000
Message-ID: <298097.c2051655770@nixpkgs.nixlore.dev>
In-Reply-To: <298097@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#issuecomment-2051655770
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer have access to an x86 mac (moved on to arm64) and so can't actually run the relevant builds. However, unless https://github.com/NixOS/nixpkgs/issues/101229 and similar issues happen, it would surprise me to not need these anymore. The patches are basically undoing 10.13+ stuff that is being added to QEMU to allow it to keep building on x86. At this point, 10.13 came out in 2017, and I think we're reaching the point where it's unreasonable to backport software to require an OS's API that has to be 7+ years old.

If only because I don't know anyone else who is invested in qemu on darwin x86 on nix, I'm not sure how to test that functionality short of me trial-and-erroring blindly by trying to fix diffs and with ofborg as my guinea pig.
