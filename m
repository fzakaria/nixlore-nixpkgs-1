From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ptpython: 3.0.28 -> 3.0.29
Date: Sun, 04 Aug 2024 05:50:04 +0000
Message-ID: <332107.c2267354149@nixpkgs.nixlore.dev>
In-Reply-To: <332107@nixpkgs.nixlore.dev>
References: <332107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332107#issuecomment-2267354149
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 332107` at b8fafeb0 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.osxphotos
- python312Packages.osxphotos

  5 packages failed to build:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  4 packages built successfully:

- python311Packages.ptpython
- python311Packages.repl-python-wakatime
- python312Packages.ptpython
- python312Packages.repl-python-wakatime
