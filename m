From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Sun, 02 Mar 2025 21:36:56 +0000
Message-ID: <385908.c2692919988@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2692919988
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, nevermind, it seems to be working. Aside from the comfort issue of non-cached build I gues we could drop updating `gcc-arm-embedded` then.

Strange, it's already cached: https://hydra.nixos.org/job/nixpkgs/cross-trunk/arm-embedded.buildPackages.gcc.x86_64-linux
