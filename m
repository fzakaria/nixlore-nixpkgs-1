From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Wed, 09 Apr 2025 07:55:13 +0000
Message-ID: <396751.c2788690950@nixpkgs.nixlore.dev>
In-Reply-To: <396751@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#issuecomment-2788690950
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing:

- `nix-build -A tpm2-pkcs11`
- `nix-build -A tpm2-pkcs11.tests`

@ofborg build tpm2-pkcs11 tpm2-pkcs11.tests
