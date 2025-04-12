From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Sat, 12 Apr 2025 16:38:08 +0000
Message-ID: <396751.c2798899329@nixpkgs.nixlore.dev>
In-Reply-To: <396751@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#issuecomment-2798899329
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 396751 --package tpm2-pkcs11-esapi --package tpm2-pkcs11 --package tpm2-pkcs11-fapi`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- tpm2-pkcs11
- tpm2-pkcs11-esapi
- tpm2-pkcs11-esapi.bin (tpm2-pkcs11-esapi.bin.bin, tpm2-pkcs11-esapi.bin.dev)
- tpm2-pkcs11-esapi.dev (tpm2-pkcs11-esapi.dev.bin, tpm2-pkcs11-esapi.dev.dev)
- tpm2-pkcs11-fapi
- tpm2-pkcs11-fapi.bin (tpm2-pkcs11-fapi.bin.bin, tpm2-pkcs11-fapi.bin.dev)
- tpm2-pkcs11-fapi.dev (tpm2-pkcs11-fapi.dev.bin, tpm2-pkcs11-fapi.dev.dev)
- tpm2-pkcs11.bin (tpm2-pkcs11.bin.bin, tpm2-pkcs11.bin.dev)
- tpm2-pkcs11.dev (tpm2-pkcs11.dev.bin, tpm2-pkcs11.dev.dev)

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- tpm2-pkcs11
- tpm2-pkcs11.bin (tpm2-pkcs11.bin.bin, tpm2-pkcs11.bin.dev)
- tpm2-pkcs11.dev (tpm2-pkcs11.dev.bin, tpm2-pkcs11.dev.dev)

  :white_check_mark: 6 packages built:

- tpm2-pkcs11-esapi
- tpm2-pkcs11-esapi.bin (tpm2-pkcs11-esapi.bin.bin, tpm2-pkcs11-esapi.bin.dev)
- tpm2-pkcs11-esapi.dev (tpm2-pkcs11-esapi.dev.bin, tpm2-pkcs11-esapi.dev.dev)
- tpm2-pkcs11-fapi
- tpm2-pkcs11-fapi.bin (tpm2-pkcs11-fapi.bin.bin, tpm2-pkcs11-fapi.bin.dev)
- tpm2-pkcs11-fapi.dev (tpm2-pkcs11-fapi.dev.bin, tpm2-pkcs11-fapi.dev.dev)
