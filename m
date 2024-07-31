From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Wed, 31 Jul 2024 22:45:26 +0000
Message-ID: <331384.c2261582756@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2261582756
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I purposely created a new function instead of updating the existing 'mapAttrsRecursiveCond' one because to avoid changing the implementation of such a base function.

It makes few to no sense.

You are creating a function that supersedes a function that already exists.
Your function covers - and should cover - the use cases of the existing function.
You are even using a ~similar~ identical signature.
Your function can or should replace the previous one.

Why the duplication?
