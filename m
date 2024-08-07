From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings.concatMapAttrsStringSep: init
Date: Wed, 07 Aug 2024 21:59:26 +0000
Message-ID: <330010.c2274421052@nixpkgs.nixlore.dev>
In-Reply-To: <330010@nixpkgs.nixlore.dev>
References: <330010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330010#issuecomment-2274421052
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed it `concatMapAttrsStringSep` as @infinisil suggested.

I noticed that `lib.mapAttrs` is implemented by a built-in function. Should I reimplement `lib.concatMapAttrsStringSep` with `lib.mapAttrs`? The "before" part of the issue description shows both candidate implementations.
