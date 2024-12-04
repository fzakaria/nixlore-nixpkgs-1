From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikoplay: init at 1.0.3
Date: Wed, 04 Dec 2024 17:01:46 +0000
Message-ID: <354929.c2518034344@nixpkgs.nixlore.dev>
In-Reply-To: <354929@nixpkgs.nixlore.dev>
References: <354929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354929#issuecomment-2518034344
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on Darwin:
```
       > ld: warning: directory not found for option '-L/private/tmp/nix-build-kikoplay-1.0.3.drv-0/source/lib/mac'
       > ld: library not found for -llua5.3
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
Please mark as broken or fix.
