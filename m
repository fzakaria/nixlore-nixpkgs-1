From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinygo
Date: Tue, 06 Feb 2024 03:14:31 +0000
Message-ID: <286566.c1928708295@nixpkgs.nixlore.dev>
In-Reply-To: <286566@nixpkgs.nixlore.dev>
References: <286566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286566#issuecomment-1928708295
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -E 'with import <nixpkgs> {}; callPackage default.nix {}'` is anti-pattern and not guaranteed to work.
