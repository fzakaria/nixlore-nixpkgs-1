From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 18 Nov 2024 15:50:37 +0000
Message-ID: <354823.c2483437826@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2483437826
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To not use `pythonRelaxDeps` unnecessarily or to use it when
possible to "directly-translate" `requirements.txt`?

Sorry, I'm not sure what you mean. If you don't need to use it, please don't use it.
Also, the build system (setuptools) understands `install_requires` passed to `setup()`, which may not always match requirements.txt.
See more details, https://packaging.python.org/en/latest/discussions/install-requires-vs-requirements/
