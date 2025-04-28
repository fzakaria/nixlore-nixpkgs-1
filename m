From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zswap: init module
Date: Mon, 28 Apr 2025 06:54:33 +0000
Message-ID: <401335.c2834158987@nixpkgs.nixlore.dev>
In-Reply-To: <401335@nixpkgs.nixlore.dev>
References: <401335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401335#issuecomment-2834158987
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Somehow make a `boot.kernel.sysmodule` option to set parameters in `/sys/module`.

I second this. Here's a draft PR that implements said module: #402455
