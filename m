From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Wed, 05 Feb 2025 04:43:45 +0000
Message-ID: <360151.c2635690997@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2635690997
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell works fine other than:

```
error: hash mismatch in fixed-output derivation '/nix/store/6zpsa71qbv050ilkcki5p3z2rn04l3qq-platform-35_r02.zip.drv':
         specified: sha1-KgsGocibUqPXDOXUBVSwlMHB0Kw=
            got:    sha1-C7VgqQp6LL0N2DSCJNUYtjj+eUk=
```
