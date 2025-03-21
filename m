From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] buildRustPackage: support fixed-point arguments via lib.extendMkDerivation
Date: Fri, 21 Mar 2025 10:19:38 +0000
Message-ID: <391398.c2742930028@nixpkgs.nixlore.dev>
In-Reply-To: <391398@nixpkgs.nixlore.dev>
References: <391398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391398#issuecomment-2742930028
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Could you help test if this makes the desired Rust package backports work?

It seems to work fine indeed. I was able to migrate a package to the `finalAttrs` pattern.
