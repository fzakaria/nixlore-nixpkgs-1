From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Sun, 26 Nov 2023 12:16:15 +0000
Message-ID: <269586.c1826768072@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-1826768072
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the use cases?

It's used inside the definition of `lib.extendDerivation'` introduced in #269785. I defined it locally there to avoid unnecessary coupling between PRs.

I also find it useful when trying to implement the support for multiple VSCode extension registries (#121583).

> And in any case, needs tests

Where could I add a test case for Nixpkgs `lib` functions?
