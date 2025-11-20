From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: neovim-unwrapped
Date: Thu, 20 Nov 2025 23:26:24 +0000
Message-ID: <402822.c3560618730@nixpkgs.nixlore.dev>
In-Reply-To: <402822@nixpkgs.nixlore.dev>
References: <402822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402822#issuecomment-3560618730
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce, but this issue is tricky to deal with. Lots of hash table randomness and nondeterminism coming from Lua.
