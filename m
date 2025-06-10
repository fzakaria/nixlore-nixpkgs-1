From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove propagated-build-inputs when static
Date: Tue, 10 Jun 2025 15:51:52 +0000
Message-ID: <411293.c2959797505@nixpkgs.nixlore.dev>
In-Reply-To: <411293@nixpkgs.nixlore.dev>
References: <411293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411293#issuecomment-2959797505
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will this break statically linking `nix` libraries? We don't separate `lib` yet.

Also `nix` checks on ofborg has been flakey for a long time. Don't mind it.
