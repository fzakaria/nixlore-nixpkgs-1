From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: _decimal extension module gets removed on darwin
Date: Wed, 06 Nov 2024 21:41:32 +0000
Message-ID: <354088.c2460840470@nixpkgs.nixlore.dev>
In-Reply-To: <354088@nixpkgs.nixlore.dev>
References: <354088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354088#issuecomment-2460840470
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it needs that relative `@rpath/…` patching to use an absolute path (or ideally configuring to not use such a path at all).
