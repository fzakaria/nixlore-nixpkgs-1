From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Tue, 08 Apr 2025 04:25:58 +0000
Message-ID: <396751.c2785188932@nixpkgs.nixlore.dev>
In-Reply-To: <396751@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#issuecomment-2785188932
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeremiahsecrist @viperML

Out of curiosity, do the FAPI errors cause problems for you, or are they just ugly? One thing we could do is patch it so there's a default error level.
