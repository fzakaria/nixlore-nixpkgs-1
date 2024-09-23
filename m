From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: accept 'includes'
Date: Mon, 23 Sep 2024 13:00:57 +0000
Message-ID: <324516.c2368157848@nixpkgs.nixlore.dev>
In-Reply-To: <324516@nixpkgs.nixlore.dev>
References: <324516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324516#issuecomment-2368157848
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a follow up this doesn't allow to generate a pure config yet beause of the `<dir prefix="xdg">fonts</dir>` that can't be overriden.
The problem this PR generated was because I had not realized the modified file was called in pkgs/development/libraries/fontconfig/default.nix (which should still be updated to use `makeFontsConf` immo).
