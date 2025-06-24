From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.11] lixVersions.*: fixes for CVE-2025-46415 and CVE-2025-46416
Date: Tue, 24 Jun 2025 15:22:35 +0000
Message-ID: <419585.c3000946199@nixpkgs.nixlore.dev>
In-Reply-To: <419585@nixpkgs.nixlore.dev>
References: <419585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419585#issuecomment-3000946199
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: build of '/nix/store/faq4pwsviv51h41w860wycxwi4qa191a-lix-doc-2.91.2-vendor.tar.gz.drv' on 'ssh://root@meduna.lossy.network' failed: hash mismatch in fixed-output derivation '/nix/store/faq4pwsviv51h41w860wycxwi4qa191a-lix-doc-2
1.2-vendor.tar.gz.drv':
        likely URL: (unknown)
         specified: sha256-F6Ld0HfRvW9r5zn8eMTP6djnV/jvwjYQet4Ghp2T90k=
            got:    sha256-Z5NcBtDRsUGtHsquLYZ933jN6MXJAT2CmU1E/c8S7SU=
error: builder for '/nix/store/faq4pwsviv51h41w860wycxwi4qa191a-lix-doc-2.91.2-vendor.tar.gz.drv' failed with exit code 1;
```
