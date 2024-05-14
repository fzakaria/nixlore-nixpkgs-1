From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:12:31 +0000
Message-ID: <311156.rc1600020947@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.7a4e6733ac27@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.7a4e6733ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600020947
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -9,43 +9,32 @@
> [...]
> -        "testing/tests/test_firmware_zip.py"
> -      ];
> -      revert = true;
> -    })
> -  ];
> -
> -  propagatedBuildInputs = [ zlib xz gzip bzip2 gnutar p7zip cabextract squashfsTools xz pycrypto ]
> +  propagatedBuildInputs = [ zlib xz gzip bzip2 gnutar p7zip capstone cabextract squashfsTools xz pycrypto ]

```suggestion
  dependencies = [ zlib xz gzip bzip2 gnutar p7zip capstone cabextract squashfsTools xz pycrypto ]
```
