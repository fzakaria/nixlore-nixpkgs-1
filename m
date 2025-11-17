From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Mon, 17 Nov 2025 21:57:38 +0000
Message-ID: <364796.c3544013248@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#issuecomment-3544013248
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding
```
env.NIX_CFLAGS_COMPILE = "-isystem ${llvmPackages.libcxx.dev}/include/c++/v1";
```
seems to allow it to continue, does anyone have a cleaner way or will I go ahead with a PR?
