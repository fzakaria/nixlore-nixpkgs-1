From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: link error `_dl_find_object@GLIBC_2.35` on aarch64 linux building rust project
Date: Fri, 13 Sep 2024 15:49:16 +0000
Message-ID: <341604.c2349265262@nixpkgs.nixlore.dev>
In-Reply-To: <341604@nixpkgs.nixlore.dev>
References: <341604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341604#issuecomment-2349265262
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding `pkg-config` to nix-shell solves link error for me on aarch64 linux. thx!
