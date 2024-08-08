From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn_9_3: init at 9.3.0.75
Date: Thu, 08 Aug 2024 06:27:20 +0000
Message-ID: <331942.c2275047164@nixpkgs.nixlore.dev>
In-Reply-To: <331942@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942#issuecomment-2275047164
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `torchWithCuda` is building fine, but `cupy` fails. Logs are available here: https://pastebin.com/veEakZAx

It looks like they are considering to drop support for CuDNN and CuDNN 9 is not supported:

https://github.com/cupy/cupy/issues/8215

I'll add a commit to this PR to use CuDNN 8 for CuPy.
