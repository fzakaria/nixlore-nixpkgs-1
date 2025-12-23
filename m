From: "ThoFrank" <ThoFrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: add darwin support
Date: Tue, 23 Dec 2025 10:34:48 +0000
Message-ID: <341988.c3686115591@nixpkgs.nixlore.dev>
In-Reply-To: <341988@nixpkgs.nixlore.dev>
References: <341988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341988#issuecomment-3686115591
X-GitHub-Login: ThoFrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice thanks @n8henrie!
Back then it just didn't build without iokit:
```
       >   = note: ld: framework not found IOKit
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `ravedude` (bin "ravedude") due to 1 previous error
       For full logs, run:
         nix log /nix/store/2i5plx36zfl6z38fm3p7ah4n0z730k5q-ravedude-0.1.8.drv
```
