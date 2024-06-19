From: "charging1948" <charging1948@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quarto cant compile typst document, because unexpected version is used
Date: Wed, 19 Jun 2024 14:23:04 +0000
Message-ID: <321006.c2178846126@nixpkgs.nixlore.dev>
In-Reply-To: <321006@nixpkgs.nixlore.dev>
References: <321006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321006#issuecomment-2178846126
X-GitHub-Login: charging1948
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was afraid that this is not easily solvable. Thanks for looking into this.
Would it be feasible to maintain a typst-version that is compatible with quarto?

Typst will surely introduce more breaking changes in the future, even after the release of Quarto 1.5.

The least that we could do is document, that there could be issues with typst support.
Perhaps on https://wiki.nixos.org?
