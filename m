From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.123.8 -> 0.124.0
Date: Fri, 22 Mar 2024 12:40:44 +0000
Message-ID: <296555.c2015015272@nixpkgs.nixlore.dev>
In-Reply-To: <296555@nixpkgs.nixlore.dev>
References: <296555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296555#issuecomment-2015015272
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `vendorHash` is invalid. I get the following error when trying to rebuild my system:

```
error: hash mismatch in fixed-output derivation '/nix/store/6sdzib7w34216bvz7iqkcvk0dw31ligy-hugo-0.124.0-go-modules.drv':
         specified: sha256-xl3X9AjlDcmjMExHvzgMp2mXJnt3jae6WNQSklHWKPQ=
            got:    sha256-LQLrbFJUW3X4F6L7JxQJRmkQFvuFraHJRBoGLt/ObSg=
```

I’ll open a PR to fix this, however there might be another underlying issue (with nixpkgs-update? with hugo derivation? with buildGoModule?).
