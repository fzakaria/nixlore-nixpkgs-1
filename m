From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-gcc-version: Remove conditional for vc4 and relibc
Date: Fri, 20 Sep 2024 00:51:02 +0000
Message-ID: <343146.c2362498831@nixpkgs.nixlore.dev>
In-Reply-To: <343146@nixpkgs.nixlore.dev>
References: <343146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343146#issuecomment-2362498831
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will rebase.

Vc4 support hasn't been completely ripped out yet so let's not remove other conditionals

CC @cleverca22 who uses it in https://github.com/librerpi/lk-overlay/blob/f2a7f7497f36e0a05cfdd3c930305566c50771c2/default.nix#L29
