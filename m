From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Mon, 26 Aug 2024 20:20:17 +0000
Message-ID: <337285.c2311014218@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2311014218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind. It downloads https://github.com/markqvist/RNode_Firmware/releases/download/1.72/rnode_firmware_lora32v21_tcxo.zip and extracts it [here](https://github.com/markqvist/Reticulum/blob/0.7.5/RNS/Utilities/rnodeconf.py#L2818).
While we could add a line there patching the shebang of `esptool.py` if that's part of the zip archive I believe that https://github.com/NixOS/nixpkgs/pull/337346 is more correct.
