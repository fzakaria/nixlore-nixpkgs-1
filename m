From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudachi-rs: 0.6.7 -> 0.6.8
Date: Tue, 26 Dec 2023 22:01:28 +0000
Message-ID: <276827.c1869792479@nixpkgs.nixlore.dev>
In-Reply-To: <276827@nixpkgs.nixlore.dev>
References: <276827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276827#issuecomment-1869792479
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the sudachipy hash needs to be updated as well

```bash
error: hash mismatch in fixed-output derivation '/nix/store/fh8m0rvf2xlamszc0kdpvjwb4v97yx3k-sudachipy-0.6.8-vendor.tar.gz.drv':
         specified: sha256-Am+ae2lgnndSDzf0GF8R1i6OPLdIlm2dLThqYqXbscA=
            got:    sha256-ARwvThfATDdzBTjPFr9yjbE/0eYvp/TCZOEGbUupJmU=
```
