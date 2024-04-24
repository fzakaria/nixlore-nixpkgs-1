From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpExtensions.opentelemetry 1.0.2 on MacOS Sonoma
Date: Wed, 24 Apr 2024 08:52:47 +0000
Message-ID: <304809.c2074433785@nixpkgs.nixlore.dev>
In-Reply-To: <304809@nixpkgs.nixlore.dev>
References: <304809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304809#issuecomment-2074433785
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just my 2 cents: `clang` is indeed the default C compiler on MacOS and it is stricter than GCC. Usually GCC is a bit more relax before adopting `clang` constraints.
