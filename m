From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_latest.pkgs.pnpm: wrapped with older nodejs
Date: Thu, 13 Mar 2025 03:09:58 +0000
Message-ID: <389299.c2719715953@nixpkgs.nixlore.dev>
In-Reply-To: <389299@nixpkgs.nixlore.dev>
References: <389299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389299#issuecomment-2719715953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodePackages.pnpm` is an [alias](https://github.com/NixOS/nixpkgs/blob/db5bf85d701272462b39059f852cb2884acba9ab/pkgs/development/node-packages/aliases.nix#L165). Use `pnpm.override { nodejs = nodejs_latest; }` instead.
In general, `nodePackages` (or its alias `nodejs.pkgs`) shouldn't be used anymore, see e.g. https://github.com/NixOS/nixpkgs/issues/229475.
