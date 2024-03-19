From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Tue, 19 Mar 2024 16:16:04 +0000
Message-ID: <291134.c2007604029@nixpkgs.nixlore.dev>
In-Reply-To: <291134@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#issuecomment-2007604029
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the Kicad (both 8.0.1 and testing 2024-03-16) GUI works fine on aarch64 NixOS. I disabled the tests completely (`doInstallCheck = false;`). Although this should be independent of `qa_cli` which checks the `kicad-cli` CLI tool.

Additionally, I get this build error when doing `nixpkgs-review pr 291134`: `ModuleNotFoundError: No module named 'distutils'` when building `python3.12-wxpython-4.2.1`.
