From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.autoprefixer: Migrate from node-packages
Date: Mon, 22 Jul 2024 21:41:57 +0000
Message-ID: <322503.c2243863607@nixpkgs.nixlore.dev>
In-Reply-To: <322503@nixpkgs.nixlore.dev>
References: <322503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322503#issuecomment-2243863607
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The move broke the eval of `autoprefixer.tests` as `packageName` is not a think anymore. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/329253
