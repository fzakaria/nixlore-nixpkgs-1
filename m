From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add unrar license and use
Date: Tue, 10 Sep 2024 23:12:16 +0000
Message-ID: <341115.c2342318577@nixpkgs.nixlore.dev>
In-Reply-To: <341115@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115#issuecomment-2342318577
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on the fedora comment I don't think the license allows us to redistribute the binaries.

It just means that the use restriction is incompatible with Fedora’s licence policy. I think it is still compatible with our lenient definition of `unfreeRedistributable`, which in any case does not cause us to redistribute binaries (and never should; cf. my standard spiel about how we would need a specific list of permitted unfree licences).
