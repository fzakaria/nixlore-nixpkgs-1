From: "rastarr" <rastarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Genymotion - does not work with QEMU
Date: Fri, 03 May 2024 03:27:18 +0000
Message-ID: <308396.c2092062080@nixpkgs.nixlore.dev>
In-Reply-To: <308396@nixpkgs.nixlore.dev>
References: <308396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308396#issuecomment-2092062080
X-GitHub-Login: rastarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I'm not really sure this is a duplicate but that's up to you.
I'm not a coder so had no idea what to do with that old 'work-around' either. I had a colleague who kindly looked at it, spent some time, and turned it in to a flake which can be found at https://github.com/fillon/nix-genymotion

And now the broken Genymotion functions great with QEMU.

Perhaps the flake code can help in fixing the package.
Thanks for the pointer to the old work-around
