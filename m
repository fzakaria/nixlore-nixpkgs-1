From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: restore output of static lib
Date: Fri, 07 Feb 2025 12:17:30 +0000
Message-ID: <379188.c2642765687@nixpkgs.nixlore.dev>
In-Reply-To: <379188@nixpkgs.nixlore.dev>
References: <379188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379188#issuecomment-2642765687
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is any other way to build the library on linux ( https://docs.racket-lang.org/inside/cs-embedding.html ), `--disable-libs` just makes it output a standalone interpreter/compiler without any libraries at all and with the boot files embedded in the binary. This shouldn't make a difference to stdenv on linux, no idea about Mac
