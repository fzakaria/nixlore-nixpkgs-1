From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types: chore use consistent payload form
Date: Wed, 11 Dec 2024 09:35:21 +0000
Message-ID: <363565.c2535312818@nixpkgs.nixlore.dev>
In-Reply-To: <363565@nixpkgs.nixlore.dev>
References: <363565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363565#issuecomment-2535312818
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason not to add that to `lib`?

```nix
mergeTypes = a: b: a.typeMerge b.functor;
```
