From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-iframework` flag added to cross-compiler (gcc)
Date: Thu, 25 Jan 2024 17:48:38 +0000
Message-ID: <283466.c1910702768@nixpkgs.nixlore.dev>
In-Reply-To: <283466@nixpkgs.nixlore.dev>
References: <283466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283466#issuecomment-1910702768
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, I was using `stdenv` wrong. [Here](https://discourse.nixos.org/t/risc-v-cross-compilation-on-aarch64-darwin/38721/3?u=leana8959)'s the solution that helped.
