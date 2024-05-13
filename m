From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: improve runtime patching
Date: Mon, 13 May 2024 20:01:40 +0000
Message-ID: <310182.c2108695010@nixpkgs.nixlore.dev>
In-Reply-To: <310182@nixpkgs.nixlore.dev>
References: <310182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310182#issuecomment-2108695010
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @WxNzEMof is there anything holding this back?

No.

I would have liked to add a test for this functionality, so it doesn't regress again, but [I don't know how to reproduce it inside a NixOS test](https://github.com/NixOS/nixpkgs/issues/306398#issuecomment-2101278038).

> It is a pretty major regression so I would like to merge it.

Be my guest, we can add the test separately later.
