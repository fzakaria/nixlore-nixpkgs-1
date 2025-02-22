From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-server_4.91.1_=E2=86=92_4.96.2?=
Date: Sat, 22 Feb 2025 18:17:08 +0000
Message-ID: <361349.c2676335927@nixpkgs.nixlore.dev>
In-Reply-To: <361349@nixpkgs.nixlore.dev>
References: <361349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361349#issuecomment-2676335927
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell the current version 4.91.1 is also increasingly more incompatible with extensions that are available in nixpkgs `vscode-extensions`.

With stable NixOS 24.11 `vscode-extensions.ms-python.python
` does work in Vscodium but not in code-server.

`openvscode-server` is similarly outdated #360522 but that one does not even support the `vscode-with-extensions.override` that `code-server` got added in https://github.com/NixOS/nixpkgs/commit/53077eb1be9da77cb117718b93594f2f3541fa2d
