From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Tue, 08 Apr 2025 05:09:51 +0000
Message-ID: <396751.c2785239224@nixpkgs.nixlore.dev>
In-Reply-To: <396751@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#issuecomment-2785239224
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, do the FAPI errors cause problems for you
 
From my experimentation yes it does cause instability. It ends up trying to use FAPI as the default despite not being configured.
