From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: fix warning
Date: Tue, 30 Jul 2024 00:29:48 +0000
Message-ID: <330931.c2257241472@nixpkgs.nixlore.dev>
In-Reply-To: <330931@nixpkgs.nixlore.dev>
References: <330931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330931#issuecomment-2257241472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon a quick check, there's some `file` option in there, which might be settable to a derivation, which then wouldn't work with `builtins.toFile`, so I wouldn't want to attempt it :)
