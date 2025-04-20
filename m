From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juliaup: init at v1.17.13
Date: Sun, 20 Apr 2025 13:53:42 +0000
Message-ID: <399988.c2817179857@nixpkgs.nixlore.dev>
In-Reply-To: <399988@nixpkgs.nixlore.dev>
References: <399988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399988#issuecomment-2817179857
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a hash mismatch trying to build this: 

```
error: hash mismatch in fixed-output derivation '/nix/store/w7b76zmabs9mccsbygq6jiyhd5qgipcj-juliaup-1.17.13-vendor-staging.drv':
         specified: sha256-Pej/SiyPb54Om3PRfL7US8d0wJf6GMwO3PjtL/oPV0U=
            got:    sha256-GMu3PVy647TMTg/AYSxkfgFqSvluH/sBSvwbPrNVKe0=
```
