From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bcg: fix for Python 3.12
Date: Mon, 22 Jul 2024 02:15:01 +0000
Message-ID: <327897.c2241915602@nixpkgs.nixlore.dev>
In-Reply-To: <327897@nixpkgs.nixlore.dev>
References: <327897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327897#issuecomment-2241915602
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please `fetchpatch` the patch rather than vendor it.

```nix
patches = [
  (fetchpatch { # https://github.com/hardwario/bch-gateway/pull/19
    name = "fix-py12.patch";
    url = "https://github.com/hardwario/bch-gateway/pull/19/commits/1314c892992d8914802b6c42602c39f6a1418fca.patch";
    hash = "";
  })
];
```
