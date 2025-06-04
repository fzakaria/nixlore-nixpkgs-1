From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] viddy: 1.2.1 -> 1.3.0
Date: Wed, 04 Jun 2025 06:09:11 +0000
Message-ID: <413295.c2938699771@nixpkgs.nixlore.dev>
In-Reply-To: <413295@nixpkgs.nixlore.dev>
References: <413295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413295#issuecomment-2938699771
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases

```console
$ nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
2411
```

and viddy 1.3.0 is already in 25.05
