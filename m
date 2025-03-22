From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: disable openssl module to fix build
Date: Sat, 22 Mar 2025 21:36:18 +0000
Message-ID: <392196.c2745837274@nixpkgs.nixlore.dev>
In-Reply-To: <392196@nixpkgs.nixlore.dev>
References: <392196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392196#issuecomment-2745837274
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarification: the last successful build on trunk (https://hydra.nixos.org/build/291812413/nixlog/1) has openssl not found. So while this will likely fall back to some obscure internal implementation for cryptography, this would *not* be a regression.
