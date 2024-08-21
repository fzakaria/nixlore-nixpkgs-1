From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Wed, 21 Aug 2024 19:45:12 +0000
Message-ID: <328582.c2302887494@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#issuecomment-2302887494
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhelmot I think people might have concerns if we depend on experimental features in nix. Also the bootstrap tarball is probably not critical, it would allow to slip it in other places more easily.
