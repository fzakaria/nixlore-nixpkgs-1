From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 4.1.2 -> 4.2.0, set meta.platforms
Date: Thu, 03 Jul 2025 12:09:03 +0000
Message-ID: <421785.c3032029509@nixpkgs.nixlore.dev>
In-Reply-To: <421785@nixpkgs.nixlore.dev>
References: <421785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421785#issuecomment-3032029509
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodejs_24` failed to build on darwin, so I couldn't really test it. At least on `x86_64-darwin` it seems to be fixed now, however `zipline` is in fact broken there, so I don't think it will work on `aarch64-darwin` either. Since this is a web app I assume most (if not all) deployments are using the nixos module on linux anyway, so I decided to set `meta.platforms` accordingly.
