From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dict
Date: Tue, 31 Dec 2024 13:01:05 +0000
Message-ID: <368885.c2566437048@nixpkgs.nixlore.dev>
In-Reply-To: <368885@nixpkgs.nixlore.dev>
References: <368885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368885#issuecomment-2566437048
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely sure that PR fixes everything. I just tried to pull in your PR branch to test this and it's still apparently failing with most of the same build errors:

Same here. Can be quickly reproduced via

```sh
nix shell github:sikmir/nixpkgs/dict#dict
```
