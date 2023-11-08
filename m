From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heygpt 0.4.1
Date: Wed, 08 Nov 2023 02:05:18 +0000
Message-ID: <266166.c1800889261@nixpkgs.nixlore.dev>
In-Reply-To: <266166@nixpkgs.nixlore.dev>
References: <266166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266166#issuecomment-1800889261
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-prefetch-github fuyufjh heygpt
{
    "owner": "fuyufjh",
    "repo": "heygpt",
    "rev": "3be31cb78971380de02f8f370658be931f1c645c",
    "sha256": "oP0yIdYytXSsbZ2pNaZ8Rrak1qJsudTe/oP6dGncGUM="
}
$ nix-prefetch-github fuyufjh heygpt --rev 5e1692eb7e8c6db22ae439f0e5564538c861de57
{
    "owner": "fuyufjh",
    "repo": "heygpt",
    "rev": "5e1692eb7e8c6db22ae439f0e5564538c861de57",
    "sha256": "gTyjj7NND5IYtnXhc454cWSzhAE+DwfPRGEWrHH+GNM="
}
```

sneaky tag-switch theory pretty much confirmed. Can we switch this package to always use commit ids in the future? If they've done it once...
