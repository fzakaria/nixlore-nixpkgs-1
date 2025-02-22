From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sat, 22 Feb 2025 23:26:33 +0000
Message-ID: <378737.c2676446078@nixpkgs.nixlore.dev>
In-Reply-To: <378737@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#issuecomment-2676446078
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it, reverted to adding abrmd in the LD_LIBRARY_PATH and the patchelf and it's working again.
