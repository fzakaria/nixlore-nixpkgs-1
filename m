From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zconfig: 4.0 -> 4.1
Date: Mon, 27 May 2024 13:55:32 +0000
Message-ID: <314864.c2133539448@nixpkgs.nixlore.dev>
In-Reply-To: <314864@nixpkgs.nixlore.dev>
References: <314864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314864#issuecomment-2133539448
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me the grype dependency of sbomnix fails to build on master x86 NixOS. It's also broken on hydra.

Works for me locally on `master` (x86_64) and so did it for the update to 0.77.4 (https://github.com/NixOS/nixpkgs/pull/310764#issuecomment-2105606795). 

> Might make a PR for that if I get around to it later.

Would be much appreciate if the failure (https://hydra.nixos.org/job/nixpkgs/trunk/grype.x86_64-linux/all) get fixed. Please mark it to be back-ported. Thanks.
