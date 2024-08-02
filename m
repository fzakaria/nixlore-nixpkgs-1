From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Fri, 02 Aug 2024 06:01:50 +0000
Message-ID: <331384.c2264624432@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2264624432
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres Nixpkgs `lib` is like the libc of the Nix ecosystem. We should be conservative about changes, particularly in the `attrsets` and `lists` sub-libraries, which have well defined, bounded behavior that everyone should be able to rely on.


> Your function covers - and should cover - the use cases of the existing function.
> You are even using a ~similar~ identical signature.

Similar does not mean equivalent, and identical signatures are not that significant.

> It makes few to no sense.

This could be considered disrespectful.

@ibizaman Your intuition about changes in `lib` was right, and I apologize for the confusion that was caused.
