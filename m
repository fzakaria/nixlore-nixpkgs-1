From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocm-runtime is still using gcc, is about to become broken by gcc13
Date: Sun, 03 Dec 2023 23:11:02 +0000
Message-ID: <271943.c1837632064@nixpkgs.nixlore.dev>
In-Reply-To: <271943@nixpkgs.nixlore.dev>
References: <271943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271943#issuecomment-1837632064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend you guys merge a PR which pins `rocmPackages` to `gcc12Stdenv` wherever you aren't really using `llvm`/`clang`.  I tried to do this, but it's far from clear *where* this needs to be done.
