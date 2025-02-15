From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.2.0 -> 9.2.1
Date: Sat, 15 Feb 2025 09:47:45 +0000
Message-ID: <381882.c2660845667@nixpkgs.nixlore.dev>
In-Reply-To: <381882@nixpkgs.nixlore.dev>
References: <381882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381882#issuecomment-2660845667
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/366656 it was suggested not to cause too many `nixos` test rebuilds. I would assume `qemu` is used in all of them and thus needs to go through `staging` as well.
