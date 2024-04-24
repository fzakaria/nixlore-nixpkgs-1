From: "brettmc" <brettmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpExtensions.opentelemetry 1.0.2 on MacOS Sonoma
Date: Wed, 24 Apr 2024 02:04:02 +0000
Message-ID: <304809.c2073860364@nixpkgs.nixlore.dev>
In-Reply-To: <304809@nixpkgs.nixlore.dev>
References: <304809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304809#issuecomment-2073860364
X-GitHub-Login: brettmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello from upstream. I'm one of the maintainers of the opentelemetry PHP extension. I'm happy to fix that error and get a new beta out, but I'd also like to update our CI/checks to pick future issues up. We test against aline:3.16 and debian:bookworm using the compiler that's provided by their respective package managers.

I can't find any way to trigger the parentheses warning mentioned here, does anybody know how to dial up the strictness to be closer/equivalent to what macos has?
