From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: air-formatter
Date: Mon, 24 Feb 2025 19:40:46 +0000
Message-ID: <384760.c2679475715@nixpkgs.nixlore.dev>
In-Reply-To: <384760@nixpkgs.nixlore.dev>
References: <384760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384760#issuecomment-2679475715
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it was quite straight forward. tower-lsp had a lingering entry in Cargo.lock, and the two entries conflicted (buildRustPackage can't handle two sources with the same name). I patched out the old one, and it compiles, but  tests fail.
