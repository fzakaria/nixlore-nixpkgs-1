From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 05:52:55 +0000
Message-ID: <350608.c2430972300@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2430972300
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Especially, it is built using the `buildRustPackage` builder and not `buildPython{Package,Application}`.

Yeah, that is essentially what maturin does. Rust gets built by the `buildPythonPackage`. Try my PR to see for yourself.
