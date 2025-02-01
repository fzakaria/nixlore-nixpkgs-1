From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 01 Feb 2025 08:59:40 +0000
Message-ID: <369283.c2628864401@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2628864401
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, we have an example of a license not found by its SPDX ID: packages licensed under `EUPL-1.2+` couldn't find a suitable license representation under `lib.licenses`. Even though I think the `EUPL-1.2+` case should be fixed from the `lib.licenses` side, `typstPackages` should also offer a way to handle such an exception.
