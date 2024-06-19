From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quarto cant compile typst document, because unexpected version is used
Date: Wed, 19 Jun 2024 12:22:09 +0000
Message-ID: <321006.c2178568123@nixpkgs.nixlore.dev>
In-Reply-To: <321006@nixpkgs.nixlore.dev>
References: <321006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321006#issuecomment-2178568123
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, unfortunately we will have to wait until Quarto 1.5 is released to have typst 0.11 support… Right now I can't figure out which patches to apply to get typst 0.11 support, and I don't think we can downgrade typst either.

You could always use a fixed version of nixpkgs before the typst upgrade, if you need that feature right now.
