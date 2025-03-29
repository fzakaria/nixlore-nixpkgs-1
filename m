From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postcss-cli: hash mismatch on esbuild dependency
Date: Sat, 29 Mar 2025 01:16:31 +0000
Message-ID: <393671.c2762966556@nixpkgs.nixlore.dev>
In-Reply-To: <393671@nixpkgs.nixlore.dev>
References: <393671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393671#issuecomment-2762966556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please repackage using `buildNpmPackage` if you want to keep this package: https://github.com/NixOS/nixpkgs/issues/229475
See https://github.com/NixOS/nixpkgs/pull/389425#issuecomment-2746819264.
