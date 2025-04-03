From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luv: 1.48.0-2 -> 1.50.0-1
Date: Thu, 03 Apr 2025 20:38:33 +0000
Message-ID: <393966.c2776866796@nixpkgs.nixlore.dev>
In-Reply-To: <393966@nixpkgs.nixlore.dev>
References: <393966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393966#issuecomment-2776866796
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it compiles against a vendored library that should be fixed to use nixpkgs' libuv, there is no reason here I think of using a vendored lib. Thanks for trying <3

I moved it to a separate package. To fix a shared library it need a hack with patching rockspec, otherwise variables are not passed to cmake. Also I've added update script.
