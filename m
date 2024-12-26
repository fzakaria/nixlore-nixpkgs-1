From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jack1
Date: Thu, 26 Dec 2024 19:42:37 +0000
Message-ID: <367870.c2563054601@nixpkgs.nixlore.dev>
In-Reply-To: <367870@nixpkgs.nixlore.dev>
References: <367870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367870#issuecomment-2563054601
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiles with `-Wno-int-conversion -Wno-incompatible-pointer-types`, not sure if that causes any runtime bugs.

https://github.com/bandithedoge/nur-packages/blob/0ce775e3359fd7a7f679b77fd997605f04117e20/pkgs/protrekkr/default.nix#L6-L12
