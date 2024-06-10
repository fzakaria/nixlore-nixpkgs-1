From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gajim_1.8.4_=E2=86=92_1.9.0?=
Date: Mon, 10 Jun 2024 15:36:40 +0000
Message-ID: <318790.c2158680933@nixpkgs.nixlore.dev>
In-Reply-To: <318790@nixpkgs.nixlore.dev>
References: <318790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318790#issuecomment-2158680933
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Set the `version` in the package file to the desired one
2. Set the `hash` value to an empty string
3. Run: `nix-build -A gajim` (from your `nixpkgs` repo) and Nix will download the new tarball and give you the correct hash
