From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14.2.1.20250322 -> 14.3.0
Date: Sun, 01 Jun 2025 09:52:04 +0000
Message-ID: <410319.c2926918615@nixpkgs.nixlore.dev>
In-Reply-To: <410319@nixpkgs.nixlore.dev>
References: <410319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410319#issuecomment-2926918615
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah, aarch64-darwin patches won't apply anymore:
https://hydra.nixos.org/build/298892689/nixlog/1/tail
(but for x86_64-darwin it builds at least)

Dropping the patches doesn't help, and there's no 14.3.0 on the usual place (yet):
https://github.com/homebrew/formula-patches/tree/master/gcc
