From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos
Date: Thu, 09 Nov 2023 23:38:48 +0000
Message-ID: <263157.c1804847457@nixpkgs.nixlore.dev>
In-Reply-To: <263157@nixpkgs.nixlore.dev>
References: <263157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263157#issuecomment-1804847457
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be an upstream issue with linux-i686:
> - https://github.com/ImageMagick/ImageMagick/issues/6820

> Maybe these commits will fix the problem:
> - https://github.com/ImageMagick/ImageMagick/commit/3a7b915d9a810ce742987b37c935f6ae8b36df10
> - https://github.com/ImageMagick/ImageMagick/commit/8f3c56fabc619c1672865257e5aafe33cbfaaf3e

See https://hydra.nixos.org/build/239665773/nixlog/1/tail

https://github.com/NixOS/nixpkgs/pull/263198#issuecomment-1784998160
