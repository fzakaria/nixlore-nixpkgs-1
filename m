From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] open-policy-agent: 1.1.0 -> 1.2.0
Date: Thu, 27 Mar 2025 17:18:03 +0000
Message-ID: <393129.c2758854243@nixpkgs.nixlore.dev>
In-Reply-To: <393129@nixpkgs.nixlore.dev>
References: <393129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393129#issuecomment-2758854243
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on aarch64-linux could be a variant of https://github.com/NixOS/nixpkgs/issues/390371?
EDIT: build is already failing, so it's not like we'd break anything new here: https://hydra.nixos.org/build/292024520
