From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmInstallHook: extract nodejsInstall{Manuals,Executables}
Date: Tue, 27 Aug 2024 15:37:58 +0000
Message-ID: <336644.c2312904443@nixpkgs.nixlore.dev>
In-Reply-To: <336644@nixpkgs.nixlore.dev>
References: <336644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336644#issuecomment-2312904443
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK This looks good. I also liked the rename to from `npm*Hook` -> `node*Hook`. Is there a chance you'd be able to run a `nixpkgs-review`? Even for a few selected packages we see in [ofborg's report](https://gist.github.com/GrahamcOfBorg/9eb0e8c02968857150f28764fb43aa35).
