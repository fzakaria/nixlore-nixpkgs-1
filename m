From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 17 Jun 2024 09:25:09 +0000
Message-ID: <318226.c2172853396@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2172853396
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it used to just use `CMAKE_{INCLUDE,LIBRARY}_PATH` but that was changed in https://github.com/NixOS/nixpkgs/commit/e0ff817c4071bdd1b4b8bc003110fd2b75c14e7a#diff-a923f95cc35b1a7b2a5853e553cca08989536827d1b7f39942e034c2627db7f7 to use `CMAKE_PREFIX_PATH` in 2010 but perhaps things have changed enough since then to make it work.
