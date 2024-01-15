From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_graphite-cli_1.0.9_=E2=86=92_1.1.1?=
Date: Mon, 15 Jan 2024 00:57:35 +0000
Message-ID: <281024.c1891145618@nixpkgs.nixlore.dev>
In-Reply-To: <281024@nixpkgs.nixlore.dev>
References: <281024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281024#issuecomment-1891145618
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving a quick check to the graphite-cli repo linked in the npm package it is archived and "moved to your mono-repo" and also it is built with yarn so nor it can migrated to buildNpmPackage nor to building from source, so my guess is that it will need to still in node2nix
