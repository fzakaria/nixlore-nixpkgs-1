From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: add image optimization programs
Date: Mon, 09 Dec 2024 16:15:32 +0000
Message-ID: <362822.c2528536788@nixpkgs.nixlore.dev>
In-Reply-To: <362822@nixpkgs.nixlore.dev>
References: <362822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362822#issuecomment-2528536788
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Could you report closure size change (`nix path-info -hS ./result`) ?

Sure thing! Appears to be the same size.

This PR:

```
/nix/store/gfsf5fajwdxpai2f4m3453j7skqzq9hs-calibre-7.21.0	  2.2G
```

Current:

```
/nix/store/d5pnnp2g6bqq04cr53rzql4l3wljwd7w-calibre-7.21.0	  2.2G
```
