From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvc5: add python package
Date: Tue, 21 May 2024 19:42:38 +0000
Message-ID: <311171.r2069485648@nixpkgs.nixlore.dev>
In-Reply-To: <311171@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171#pullrequestreview-2069485648
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would call the overridable variable something more like `withPythonBindings` to further show that it's part of the package.

Also, the current formatting is generating a lot of diffs that are frankly a bit unsightly. Perhaps consider reformatting it with `nixfmt-rfc-style` while you're at it?
