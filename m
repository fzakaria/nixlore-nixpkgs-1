From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto-rng: disable test due to slow aarch64 counter
Date: Sun, 17 Nov 2024 05:53:07 +0000
Message-ID: <356634.c2480937385@nixpkgs.nixlore.dev>
In-Reply-To: <356634@nixpkgs.nixlore.dev>
References: <356634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356634#issuecomment-2480937385
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or perhaps should mark this broken on aarch64 -- having a crypto library with a broken assumption seems wrong.
