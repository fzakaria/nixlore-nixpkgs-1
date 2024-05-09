From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BlackBox Terminal doesn't seems to support Sixel
Date: Thu, 09 May 2024 16:10:33 +0000
Message-ID: <310193.c2102973241@nixpkgs.nixlore.dev>
In-Reply-To: <310193@nixpkgs.nixlore.dev>
References: <310193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310193#issuecomment-2102973241
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the place where you use `blackbox-terminal`, presumably `environment.systemPackages`, change `blackbox-terminal` to `(blackbox-terminal.override { sixelSupport = true; })`. Check https://nixos.org/manual/nixpkgs/stable/#chap-overrides for more examples
