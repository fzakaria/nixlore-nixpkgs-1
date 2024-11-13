From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hermes-json: fix vendored simdjson with clang-19
Date: Wed, 13 Nov 2024 13:06:02 +0000
Message-ID: <355529.c2473568336@nixpkgs.nixlore.dev>
In-Reply-To: <355529@nixpkgs.nixlore.dev>
References: <355529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355529#issuecomment-2473568336
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I take it there's no way to give this package a pre built `simdjson` at all?

https://github.com/velveteer/hermes/blob/master/hermes-json.cabal

tho note that simdjson is not built as a shared library, contains a 4MB header, 2MB cpp file and the .a file is 88K
