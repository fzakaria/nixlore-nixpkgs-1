From: "Redcroft" <Redcroft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve unstable (v18.5.1) - `GLIBC_2.2.5' not found
Date: Thu, 09 Nov 2023 11:32:49 +0000
Message-ID: <265476.c1803661375@nixpkgs.nixlore.dev>
In-Reply-To: <265476@nixpkgs.nixlore.dev>
References: <265476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265476#issuecomment-1803661375
X-GitHub-Login: Redcroft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue, but this command seems to install the free edition, not studio?

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/14f2ba715dc95b85716dabbf192327d7a031522f#davinci-resolve`
