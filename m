From: "waruqi" <waruqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmake create has bug
Date: Mon, 27 May 2024 15:22:02 +0000
Message-ID: <314313.c2133689358@nixpkgs.nixlore.dev>
In-Reply-To: <314313@nixpkgs.nixlore.dev>
References: <314313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314313#issuecomment-2133689358
X-GitHub-Login: waruqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can run `xmake -rv` and see verbose link command.

I think this should be a gcc/clang compiler issue on nixos, nothing to do with xmake.
