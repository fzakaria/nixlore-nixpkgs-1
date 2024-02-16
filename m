From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbe: 1.1 -> 1.2
Date: Fri, 16 Feb 2024 15:07:02 +0000
Message-ID: <289276.c1948553179@nixpkgs.nixlore.dev>
In-Reply-To: <289276@nixpkgs.nixlore.dev>
References: <289276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289276#issuecomment-1948553179
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GrahamcOfBorg build hare

`harec` and `hare` are using a pinned version of `qbe`. Locally, I've managed to build them with `qbe-1.2`.

After this PR is merged, both of those packages will be able to use the `qbe` package without the need of overriding it.
