From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 11:28:22 +0000
Message-ID: <288509.c1941283509@nixpkgs.nixlore.dev>
In-Reply-To: <288509@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#issuecomment-1941283509
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think it would be nicer to test for the evaluation of the stdenv of pkgsi686Linux somehow and check that it is supported (and then do that check _instead of_ the `isx86_64`).

But for now this would give me a workaround other than cutting out the ldso module entirely.
