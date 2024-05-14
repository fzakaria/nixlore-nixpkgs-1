From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning while doing nix-env -u
Date: Tue, 14 May 2024 23:33:10 +0000
Message-ID: <306276.c2111325840@nixpkgs.nixlore.dev>
In-Reply-To: <306276@nixpkgs.nixlore.dev>
References: <306276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306276#issuecomment-2111325840
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by some packages starting to use `lib.warn` for deprecations: https://github.com/NixOS/nixpkgs/blob/e5d9b197e9f13b29ca797e6a0aab21840eab64d4/pkgs/top-level/aliases.nix#L777
