From: "mogeko" <mogeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Sat, 11 May 2024 13:13:31 +0000
Message-ID: <308090.c2105741843@nixpkgs.nixlore.dev>
In-Reply-To: <308090@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#issuecomment-2105741843
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just noticed this PR. I didn't look into the code yet, but you might want to steal some of the code from https://github.com/numtide/nixos-rke2/blob/main/modules/nixos/rke2/default.nix This code is battle-tested in a few deployments already.

Thank you for your suggestion!

I have carefully studied [its code](https://github.com/numtide/nixos-rke2/blob/main/modules/nixos/rke2/default.nix ). **Our general idea is the same**, but the way it sets kernel parameters is more reasonable.

I have transplanted this part of the code.
