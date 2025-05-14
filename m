From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape-with-extensions: actually use all extensions by default
Date: Wed, 14 May 2025 00:19:01 +0000
Message-ID: <366537.c2878251617@nixpkgs.nixlore.dev>
In-Reply-To: <366537@nixpkgs.nixlore.dev>
References: <366537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366537#issuecomment-2878251617
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only kept the previous behaviour https://github.com/NixOS/nixpkgs/commit/67b4880faa39b71356c6a085d4addce61a4f454d

I guess it might make sense to default the argument to `null` like `gimp-with-plugins` does, since with `[]`, the `inkscape-with-extensions` is identical to `inkscape` and thus pointless without the override.
