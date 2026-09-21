From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 21 Sep 2026 18:21:35 +0000
Message-ID: <379544.c5765394174@nixpkgs.nixlore.dev>
In-Reply-To: <379544@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#issuecomment-5765394174
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely a good idea. It would also be awesome to allow making arm64ec WINE/FEX a binfmt handler for x86_64-windows programs, though that should not block this PR.

Is there a way to prevent the footgun of FEX not supporting non-4K pagesize ARM systems? Perhaps binfmt can do a runtime check and fall back to to qemu in that case?
