From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Mon, 26 Aug 2024 20:09:34 +0000
Message-ID: <337285.c2310995657@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2310995657
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the only line where `~/.config/rnodeconf/update/.../esptool.py` is written is https://github.com/markqvist/Reticulum/blob/0.7.5/RNS/Utilities/rnodeconf.py#L2300.
