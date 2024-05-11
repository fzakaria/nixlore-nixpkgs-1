From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.uqbar: add modules to unbreak tests
Date: Sat, 11 May 2024 07:30:56 +0000
Message-ID: <310742.c2105615199@nixpkgs.nixlore.dev>
In-Reply-To: <310742@nixpkgs.nixlore.dev>
References: <310742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310742#issuecomment-2105615199
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310742` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.abjad
- python311Packages.abjad.dist
- python312Packages.abjad
- python312Packages.abjad.dist

  4 packages built:

- python311Packages.uqbar
- python311Packages.uqbar.dist
- python312Packages.uqbar
- python312Packages.uqbar.dist
