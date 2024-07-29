From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3-venv broken
Date: Mon, 29 Jul 2024 01:44:42 +0000
Message-ID: <330583.c2254784648@nixpkgs.nixlore.dev>
In-Reply-To: <330583@nixpkgs.nixlore.dev>
References: <330583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330583#issuecomment-2254784648
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this problem.

> `/nix/store/bk06jpp1hswx6i8zyzbk4lgkfyq92qic-python3.10-pip-22.3.1/lib/python3.10/site-packages/pip/_internal/cli/base_command.py`

Since you don't seem to use pip from venv, could you check your $PATH?
