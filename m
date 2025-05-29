From: "cadkin" <cadkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Thu, 29 May 2025 01:02:11 +0000
Message-ID: <405793.c2917943781@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2917943781
X-GitHub-Login: cadkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related: #398669

Although, this branch seems to cross compile fine given that everything is using a newer GCC version now. Maybe clang on darwin is lagging behind enough for this problem to crop up here as well?

Either way, a fix might be something similar to [this](https://github.com/NixOS/nixpkgs/blob/e0fc6ccfe3c7419fbbd25d9a933eef5906529ad0/pkgs/development/libraries/gettext/default.nix#L135).
