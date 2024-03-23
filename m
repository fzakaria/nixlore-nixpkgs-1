From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GPU support to btop
Date: Sat, 23 Mar 2024 11:54:54 +0000
Message-ID: <297487.c2016468328@nixpkgs.nixlore.dev>
In-Reply-To: <297487@nixpkgs.nixlore.dev>
References: <297487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297487#issuecomment-2016468328
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try compiling btop and linking statically? You might also try using btop's `Makefile` instead of directly using `cmake` like the derivation does.
