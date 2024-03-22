From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: fix invalid vendorHash
Date: Fri, 22 Mar 2024 14:15:18 +0000
Message-ID: <298026.c2015200285@nixpkgs.nixlore.dev>
In-Reply-To: <298026@nixpkgs.nixlore.dev>
References: <298026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298026#issuecomment-2015200285
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the mismatch on unstable after update
```
error: hash mismatch in fixed-output derivation '/nix/store/6sdzib7w34216bvz7iqkcvk0dw31ligy-hugo-0.124.0-go-modules.drv':
         specified: sha256-xl3X9AjlDcmjMExHvzgMp2mXJnt3jae6WNQSklHWKPQ=
            got:    sha256-LQLrbFJUW3X4F6L7JxQJRmkQFvuFraHJRBoGLt/ObSg=
```
