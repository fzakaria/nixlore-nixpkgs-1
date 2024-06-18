From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Tue, 18 Jun 2024 20:33:45 +0000
Message-ID: <318995.c2176922841@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2176922841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks non-trivial: https://github.com/google/jax/compare/jaxlib-v0.4.29...jaxlib-v0.4.30
`jax` seems to now depend directly on `jaxlib`: https://jax.readthedocs.io/en/latest/changelog.html#jax-0-4-30-june-18-2024
