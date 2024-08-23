From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Fri, 23 Aug 2024 23:01:09 +0000
Message-ID: <333744.c2307906321@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#issuecomment-2307906321
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the generation of meson cross file: https://github.com/NixOS/nixpkgs/pull/336718#issuecomment-2307887576
