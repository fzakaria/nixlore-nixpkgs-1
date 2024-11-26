From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] opensc: 0.25.1 -> 0.26.0
Date: Tue, 26 Nov 2024 18:42:11 +0000
Message-ID: <355910.r2462424500@nixpkgs.nixlore.dev>
In-Reply-To: <355910@nixpkgs.nixlore.dev>
References: <355910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355910#pullrequestreview-2462424500
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, looks like one driver was disabled which might not be suitable for a backport to stable. Could we maybe revert https://github.com/OpenSC/OpenSC/pull/3152?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355910`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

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
