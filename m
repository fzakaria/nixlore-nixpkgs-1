From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixiefairy: init at 0.2.5
Date: Sun, 18 May 2025 18:55:59 +0000
Message-ID: <407446.c2889152748@nixpkgs.nixlore.dev>
In-Reply-To: <407446@nixpkgs.nixlore.dev>
References: <407446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407446#issuecomment-2889152748
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient thanks for your help and patience!

I removed the `pkg_resources` dependency from the tests (v0.2.5) in favor of `importlib.metadata` (see deprecation note https://setuptools.pypa.io/en/latest/pkg_resources.html) and added the `pytestCheckHook`.

The tests in `pixiefairy` are really bare and only check for smoke really. I hope it's not a blocking issue for this getting merged.
