From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bs-manager: Can't install mods
Date: Wed, 26 Mar 2025 00:48:37 +0000
Message-ID: <393255.c2752882536@nixpkgs.nixlore.dev>
In-Reply-To: <393255@nixpkgs.nixlore.dev>
References: <393255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393255#issuecomment-2752882536
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was encountering this issue whilst developing the package. I believe what ended up solving it was just a) not using steam to mod at all and B) deleting an instance and starting again.

This package also currently has a PR open to rebuild the whole thing from source which may fix it.

I've not encountered this bug since getting BSM merged into nixpkgs so I would have no idea how to replicate it
