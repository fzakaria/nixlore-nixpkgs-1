From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: support aarch64-darwin
Date: Mon, 14 Jul 2025 21:30:46 +0000
Message-ID: <424164.c3071047767@nixpkgs.nixlore.dev>
In-Reply-To: <424164@nixpkgs.nixlore.dev>
References: <424164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424164#issuecomment-3071047767
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this also true for Linux platform without cuda?

nix-build -E 'with import ./. { }; python312Packages.xgrammar'

was built without any issues for linux x86 without cuda
