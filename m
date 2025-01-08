From: "fndov" <fndov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Wed, 08 Jan 2025 21:10:59 +0000
Message-ID: <309662.c2578675458@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2578675458
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having an issue using the clangd language server with zed, but installing clangd as a native package solved it
`home.packages = [ pkgs.clang-tools ];`
