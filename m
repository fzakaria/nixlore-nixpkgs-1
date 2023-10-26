From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libretro.beetle-snes (aka mednafen-snes)
Date: Thu, 26 Oct 2023 22:56:16 +0000
Message-ID: <263622.c1782012322@nixpkgs.nixlore.dev>
In-Reply-To: <263622@nixpkgs.nixlore.dev>
References: <263622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263622#issuecomment-1782012322
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This core itself seems to be kinda old and not updated anymore. Also not sure how interesting it is, considering it is based in a old version of bsnes.

Maybe we can just remove it? Is there any reason you want to use it, or it is just an issue because it makes `retroarchFull` fail?
