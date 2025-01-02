From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Thu, 02 Jan 2025 08:03:04 +0000
Message-ID: <370146.c2567398765@nixpkgs.nixlore.dev>
In-Reply-To: <370146@nixpkgs.nixlore.dev>
References: <370146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370146#issuecomment-2567398765
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hard to tell given the logger doesn't log all the args but it seems like it is c++ even though  using gcc to compile, in which case probably needs https://boringssl.googlesource.com/boringssl/+/c70190368c7040c37c1d655f0690bcde2b109a0d%5E%21/#F0

similar to: https://github.com/NixOS/nixpkgs/pull/367783/commits/901b68f2e6de616e33dbfc3795b9db043cee225c
