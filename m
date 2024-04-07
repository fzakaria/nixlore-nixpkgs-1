From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_fts_xapian: 1.7.9 -> 1.7.10
Date: Sun, 07 Apr 2024 14:08:08 +0000
Message-ID: <300497.c2041482935@nixpkgs.nixlore.dev>
In-Reply-To: <300497@nixpkgs.nixlore.dev>
References: <300497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300497#issuecomment-2041482935
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a few of 

```
error: hash mismatch in fixed-output derivation '/nix/store/3c69fbjc4r1i28jqgqhx4r7m5sh3w8g7-source.drv':
         specified: sha256-Gzr0365lY9wAvmXeVungD2z44WHC+AI0a1xLWy3mCK4=
            got:    sha256-Yd14kla33qAx4Hy0ZdE08javvki3t+hCEc3OTO6YfkQ=
error: 1 dependencies of derivation '/nix/store/5saam3q6ckmby0rwihwzhpngdq3rh9wl-dovecot-fts-xapian-1.7.10.drv' failed to build
```

today… Maybe the tag was updated?

Seems the release archive dates from ~1h after this MR was created.
