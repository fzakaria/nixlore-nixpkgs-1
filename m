From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Arcan updates
Date: Wed, 19 Jun 2024 18:39:20 +0000
Message-ID: <310831.c2179300074@nixpkgs.nixlore.dev>
In-Reply-To: <310831@nixpkgs.nixlore.dev>
References: <310831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310831#issuecomment-2179300074
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        > Cloning Fossil https://chiselapp.com/user/letoram/repository/arcan [c01fceef633c2e61] into /nix/store/835dqzmzrs7xz1hl99iy0iqh7r59b3px-fossil-archive
>        > Unable to verify SSL cert from chiselapp.com
>        >   subject:   CN = chiselapp.com
>        >   issuer:    C = US, O = Let's Encrypt, CN = R11
>        >   notBefore: 2024-06-09 03:40:05 UTC
>        >   notAfter:  2024-09-07 03:40:04 UTC
>        >   sha256:    6cc834918e340d11bef923b212de10c0523e34d756b216a23a68613d53d7fd94
>        > accept this cert and continue (y/N/fingerprint)?
>        > SSL cert declined
>        > Clone done, wire bytes sent: 0  received: 0  remote:
>        > server returned an error - clone aborted
>        For full logs, run 'nix log /nix/store/mwa8xcynfz1awzw51bggw120m97gdcwp-fossil-archive.drv'.
> ```

Still getting this, perhaps `fetchfossil` needs `SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt"`?
