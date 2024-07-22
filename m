From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Mon, 22 Jul 2024 15:22:24 +0000
Message-ID: <324665.c2243226487@nixpkgs.nixlore.dev>
In-Reply-To: <324665@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#issuecomment-2243226487
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't sound right for a compiler-like program to emit code based on the locale of the developer's machine. It's okay to set them as attributes for testing purposes anyway.

Update:

Please ignore my previous comment about adding locale configuration. I confused `LOCALE_ARCHIVE` with the locale configuration. The former points to the resources the package depends upon. The ability to specify such resources through the [`LOCALE_ARCHIVE`](https://nixos.org/manual/nixpkgs/unstable/#locales) environment variable is Nixpkgs-specific.

I'll inspect it and see if we should pass `LOCALE_ARCHIIVE` into `makeWrapper`.
