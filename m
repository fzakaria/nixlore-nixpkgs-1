From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Wed, 10 Jul 2024 00:09:55 +0000
Message-ID: <306782.c2219096902@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2219096902
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting to investigate this. It looks like the problematic commit is b1ef46706f5f566419b6798ea888b6d60e3387ef. That commit switched it from using LLVM 9 to 13.

There are some reports that `xeus-cling` isn't compatible with LLVM 13: https://github.com/jupyter-xeus/xeus-cling/issues/513
