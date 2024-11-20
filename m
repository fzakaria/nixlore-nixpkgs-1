From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.{pytensor,pymc}: fix hash
Date: Wed, 20 Nov 2024 13:37:00 +0000
Message-ID: <357486.r2448643681@nixpkgs.nixlore.dev>
In-Reply-To: <357486@nixpkgs.nixlore.dev>
References: <357486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357486#pullrequestreview-2448643681
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ nix-prefetch-github pymc-devs pymc --rev v5.18.2
{
    "owner": "pymc-devs",
    "repo": "pymc",
    "rev": "c17491d96e4df5f268ea088101a8fdf62b7ee590",
    "hash": "sha256-JA5xBoqNC6F97Obs+0ig/ALw1rkUVX7A0bStKHS+uv4="
}

❯ nix-prefetch-github pymc-devs pytensor --rev rel-2.26.3
{
    "owner": "pymc-devs",
    "repo": "pytensor",
    "rev": "33a4d4882cc14c1a4a24ec24a5ebb7a1065bcbae",
    "hash": "sha256-RhicZSVkaDtIngIOvzyEQ+VMZwdV45wDk7e7bThTIh8="
}
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
