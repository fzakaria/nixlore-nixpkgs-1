From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Wed, 10 Jul 2024 13:23:39 +0000
Message-ID: <326083.c2220502827@nixpkgs.nixlore.dev>
In-Reply-To: <326083@nixpkgs.nixlore.dev>
References: <326083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326083#issuecomment-2220502827
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be a floating point number issue.

~~On which processor architecture are you building and running the test?~~
~~The failure only seem to be happening on aarch64-darwin.~~

I spoke too soon, seems like it also affects x86_64-linux on Hydra:
https://hydra.nixos.org/build/265952391/nixlog/1/tail
