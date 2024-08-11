From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alire: only indicate support for linux
Date: Sun, 11 Aug 2024 20:23:07 +0000
Message-ID: <333102.c2282878378@nixpkgs.nixlore.dev>
In-Reply-To: <333102@nixpkgs.nixlore.dev>
References: <333102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333102#issuecomment-2282878378
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works on x86_64-darwin though https://hydra.nixos.org/build/267885288
This is rather a dependency problem, consider setting `meta.broken = stdenv.isDarwin && stdenv.isAarch64;` instead, or just leave it since the eval error is essentially the same
