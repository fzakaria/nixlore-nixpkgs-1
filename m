From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `environment.etc` cannot accept a directory as `source` with `mode` not equal to `"symlink"`
Date: Wed, 20 Aug 2025 23:15:01 +0000
Message-ID: <200744.c3208340220@nixpkgs.nixlore.dev>
In-Reply-To: <200744@nixpkgs.nixlore.dev>
References: <200744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200744#issuecomment-3208340220
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ditto! @rnhmjoj 's suggestion didn't seem to work for me (I also tried `/**/*`). Maybe a custom nix function could recursively add files?
