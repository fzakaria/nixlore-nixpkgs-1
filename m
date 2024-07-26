From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kaleido: init at 0.2.1
Date: Fri, 26 Jul 2024 05:45:52 +0000
Message-ID: <330071.c2252018135@nixpkgs.nixlore.dev>
In-Reply-To: <330071@nixpkgs.nixlore.dev>
References: <330071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330071#issuecomment-2252018135
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to  https://github.com/plotly/Kaleido/blob/master/repos/linux_scripts/README.md and https://github.com/plotly/Kaleido/blob/master/repos/kaleido/py/setup.py#L69, I don't think Kaleido is just to be so simple. It seems the Kaleido also relies on the binary built by its c++ part.

By the way, we need to patch the `distutils` in https://github.com/plotly/Kaleido/blob/master/repos/kaleido/py/setup.py#L6 to fix this package in python 3.12.
