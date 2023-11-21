From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: 0.13 -> 0.14
Date: Tue, 21 Nov 2023 00:09:57 +0000
Message-ID: <268388.c1820007438@nixpkgs.nixlore.dev>
In-Reply-To: <268388@nixpkgs.nixlore.dev>
References: <268388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268388#issuecomment-1820007438
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing

```
unpacking source archive /build/v0.14.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/nb9x369v7g69wzd81ap6xnhdarixbhp2-source.drv':
         specified: sha256-dz7ZswOUDmWxzVM3j5GTlC/Tu8Wfgyn1QT5nIqBanrs=
            got:    sha256-hYBD5XFjM2AEsQm7yKEHkfjwLZmXTxkY/6S3hs1uBPw=
```

(I guess the tag was moved from an older commit to https://github.com/markfasheh/duperemove/commit/ebc8c1f0db110f0dde84274cdf036f4d7451674c?)
