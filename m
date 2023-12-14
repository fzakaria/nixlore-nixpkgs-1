From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: use NIX_BUILD_CORES threads for xz decompression
Date: Thu, 14 Dec 2023 19:20:07 +0000
Message-ID: <274062.c1856443513@nixpkgs.nixlore.dev>
In-Reply-To: <274062@nixpkgs.nixlore.dev>
References: <274062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274062#issuecomment-1856443513
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin do you think this would be okay? Or should I also add threading to all archive types (that are trivial to add, like zstd) before submitting?
