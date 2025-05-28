From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.11.8 -> 0.12.2
Date: Wed, 28 May 2025 18:09:58 +0000
Message-ID: <409178.c2917194781@nixpkgs.nixlore.dev>
In-Reply-To: <409178@nixpkgs.nixlore.dev>
References: <409178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409178#issuecomment-2917194781
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we backport this upgrade or would it break existing installations? would really love to use this in nixos 25.05 on my riscv server :) (this is the first version which compiles on it)

There is nothing in their changelog which would lead me to believe that it breaks anything (on purpose obv). Database backups are recommended but upgrades should be automatic.
