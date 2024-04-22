From: "harrisonkaiser" <harrisonkaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] llvm: stop running strip-preserve-atime.test
Date: Mon, 22 Apr 2024 20:31:20 +0000
Message-ID: <306061.c2070901328@nixpkgs.nixlore.dev>
In-Reply-To: <306061@nixpkgs.nixlore.dev>
References: <306061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306061#issuecomment-2070901328
X-GitHub-Login: harrisonkaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the unexpected error of `llvm,  llvm.passthru.tests on x86_64-darwin` was a timeout: 
```
error: building of '/nix/store/yfcqwv66nzmqg3fpy35lnr1q7cnp94c0-llvm-16.0.6.drv^out' from .drv file timed out after 3600 seconds
```
