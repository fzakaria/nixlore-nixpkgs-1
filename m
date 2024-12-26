From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Thu, 26 Dec 2024 16:37:57 +0000
Message-ID: <366956.c2562938755@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#issuecomment-2562938755
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, It builds on `aarch64-darwin` but when I tried on `aarch64-linux` it gave an error. It's definitely an issue with `undmg`, I tried extracting the dmg manually using the program from nixpkgs as well as from source and got the same error: `error reading`

That's strange. Have you tried `_7zz`? 7zip supports more compression formats, and the `_7zz` package provides an unpack hook so that you only need a `postUnpack` for custom steps without overwriting the whole `unpackPahse`.
