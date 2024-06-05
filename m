From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LunarVim has an invalid CC value
Date: Wed, 05 Jun 2024 02:40:19 +0000
Message-ID: <300254.c2148751024@nixpkgs.nixlore.dev>
In-Reply-To: <300254@nixpkgs.nixlore.dev>
References: <300254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300254#issuecomment-2148751024
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in my personal config I've overridden the `installPhase` script to use `--set CC ${stdenv.cc.targetPrefix}cc` rather than `--prefix CC : ${stdenv.cc.targetPrefix}cc` and it seems to be working for me
