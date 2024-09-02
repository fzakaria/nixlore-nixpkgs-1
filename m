From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vencord: 1.9.5 -> 1.10.1
Date: Mon, 02 Sep 2024 17:42:23 +0000
Message-ID: <332423.c2325144044@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423#issuecomment-2325144044
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be causing a hash mismatch:

```
error: hash mismatch in fixed-output derivation '/nix/store/s0vf0d8wbvqm1ck06qdf0k8bycsfzajq-source.drv':
        likely URL: https://github.com/Vendicated/Vencord.git
         specified: sha256-krNo5CMQ70xEAdsK8Ix/7L8wOJq8yyRbGj9o5NzRYfk=
            got:    sha256-PPzFCMifAeg9TosUwP/asvmSFIDDvdN7MHLeNNV2VH8=
```
