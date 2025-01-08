From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Wed, 08 Jan 2025 14:17:11 +0000
Message-ID: <368138.c2577782889@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2577782889
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a hash mismatch:

```
 error: hash mismatch in fixed-output derivation '/nix/store/cwl6z71k7qyks4c6bn0hjvhmlx7vmfwy-rquickshare-pnpm-deps.drv':
         specified: sha256-V46V/VPwCKEe3sAp8zK0UUU5YigqgYh1GIOorqIAiNE=
            got:    sha256-gEQ5odnvYac6A0oY3l9f4CDwMrOjfqYWiARJk3NUuSM=
error: hash mismatch in fixed-output derivation '/nix/store/n265f6fb23xsl0asd8k1q7igl9g9yj9m-rquickshare-legacy-pnpm-deps.drv':
         specified: sha256-sDHysaKMdNcbL1szww7/wg0bGHOnEKsKoySZJJCcPik=
            got:    sha256-qLIIQ3OeKFLg0bbWmrZyvHdjYku5OujCJuTxmPCcHt4=
```

@PerchunPak can you invalidate the cache and make sure it is correct?
