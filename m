From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opshin: 0.24.1 -> 0.24.2
Date: Wed, 28 May 2025 13:30:38 +0000
Message-ID: <402433.c2916375311@nixpkgs.nixlore.dev>
In-Reply-To: <402433@nixpkgs.nixlore.dev>
References: <402433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402433#issuecomment-2916375311
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propagating `cbor2WithoutCExtensions` in `python3Packages` will cause collisions with packages that propagate `cbor2`. Is it possible to prefer one over the other across all of python3Packages?
