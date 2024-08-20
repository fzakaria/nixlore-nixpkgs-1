From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add customPath support for non-standard PyPI directory structures
Date: Tue, 20 Aug 2024 06:55:31 +0000
Message-ID: <335990.c2298105949@nixpkgs.nixlore.dev>
In-Reply-To: <335990@nixpkgs.nixlore.dev>
References: <335990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335990#issuecomment-2298105949
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use `fetchurl` directly?

I did but it was recommended  to use fetchPypi instead as that's the better option.
