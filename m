From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libnvidia-pkcs11.so` missing RPATH entry for `libcrypto.so.1.1`
Date: Sat, 09 Dec 2023 10:48:58 +0000
Message-ID: <273064.c1848368558@nixpkgs.nixlore.dev>
In-Reply-To: <273064@nixpkgs.nixlore.dev>
References: <273064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273064#issuecomment-1848368558
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. Better to not ship it than ship it broken, especially if nobody needs it.
