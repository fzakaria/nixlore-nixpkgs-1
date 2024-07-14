From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-langservers-extracted:_avoid_vscodium_ru?= =?utf-8?q?ntime_dependencies_by_=E2=80=A6?=
Date: Sun, 14 Jul 2024 20:26:11 +0000
Message-ID: <326571.c2227474110@nixpkgs.nixlore.dev>
In-Reply-To: <326571@nixpkgs.nixlore.dev>
References: <326571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326571#issuecomment-2227474110
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `unzip` to `nativeBuildInputs` when building on Darwin should be sufficient.
