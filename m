From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zstd
Date: Mon, 18 Dec 2023 05:19:14 +0000
Message-ID: <267458.c1859575519@nixpkgs.nixlore.dev>
In-Reply-To: <267458@nixpkgs.nixlore.dev>
References: <267458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267458#issuecomment-1859575519
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5fcb8660ddddb1ec92ebcfa048f7ef4f11260a27/pkgs/tools/compression/zstd/default.nix#L24

It's still 1.5.5 in current master branch. When someone update it the next time, they will check if it can be built. Other versions are not supported by nixpkgs.
