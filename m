From: "aib" <aib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ociTools.buildContainer erroring with "path [foo] is not in the Nix store"
Date: Mon, 03 Jun 2024 10:49:50 +0000
Message-ID: <316652.c2144884673@nixpkgs.nixlore.dev>
In-Reply-To: <316652@nixpkgs.nixlore.dev>
References: <316652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316652#issuecomment-2144884673
X-GitHub-Login: aib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's due to the writeReferencesToFile -> writeClosure change in e9fd4389d2cc2289150d067623c908870ee556e3 . I'll continue applying my non-nix-specific skills to try to debug further...
