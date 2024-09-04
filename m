From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 04 Sep 2024 21:12:49 +0000
Message-ID: <302959.c2330150772@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#issuecomment-2330150772
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should probably build the documentation in the `buildPhase`, e.g. in `postBuild`, and only move the files to `$doc` in the `postInstall` hook. I haven't built this derivation yet, is the documentation reproducable? It seems to include the build time in the pdf.
> 
> The PDF files should be copied to `$doc/share/doc/`, so that they are actually merged in `/run/current-system/sw/share/doc` if you have `documentation.doc.enable = true` in your NixOS config.

Resolved with 2850d8272119b6314ffbfcf52c0ebad76db7d401
