From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,rustc: 1.75.0 -> 1.76.0
Date: Thu, 07 Mar 2024 09:31:12 +0000
Message-ID: <289940.c1983091864@nixpkgs.nixlore.dev>
In-Reply-To: <289940@nixpkgs.nixlore.dev>
References: <289940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289940#issuecomment-1983091864
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, why the hell are things like ["unused import"](https://hydra.nixos.org/build/251985373/nixlog/30/tail) a hard error in nixpkgs?  That might be for some strict upstream CI but not here/default.
