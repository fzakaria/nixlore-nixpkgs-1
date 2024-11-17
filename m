From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] opensc: 0.25.1 -> 0.26.0
Date: Sun, 17 Nov 2024 06:36:11 +0000
Message-ID: <355910.c2480953058@nixpkgs.nixlore.dev>
In-Reply-To: <355910@nixpkgs.nixlore.dev>
References: <355910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355910#issuecomment-2480953058
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mind doing the same cherry picks against 24.11?

Anyway, LGTM:

Result of `nixpkgs-review pr 355910` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built:

- chrome-token-signing
- hw-probe
- libdigidocpp
- libdigidocpp.bin
- libdigidocpp.dev
- libdigidocpp.lib
- opensc
- pkcs11-provider
- qdigidoc
- rng-tools
- step-kms-plugin
- tpm2-pkcs11
- tpm2-pkcs11.bin
- tpm2-pkcs11.dev
- vmware-horizon-client
