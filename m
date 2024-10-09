From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Wed, 09 Oct 2024 21:50:40 +0000
Message-ID: <345658.c2403493343@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2403493343
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> allowNonSource{,Predicate} already exists.

Thanks

> This is just a redirecting of the alias tensorflow from tensorflow-build to tensorflow-bin.

Well that's where we diverge: I haven't been considering `tensorflow` to be the alias, I considered it to be the identity, and I consider `tensorflow-build` to be a private implementation detail since there's no visible pattern of using `-build` suffix to identify source builds. I'd like nixpkgs to offer a predictable way to reference source-built packages, as contrasted to fallback proxies and temporary `-bin` substitutes
