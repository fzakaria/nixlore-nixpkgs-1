From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.32.00 -> 6.32.02
Date: Fri, 28 Jun 2024 15:39:57 +0000
Message-ID: <322283.c2197199442@nixpkgs.nixlore.dev>
In-Reply-To: <322283@nixpkgs.nixlore.dev>
References: <322283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322283#issuecomment-2197199442
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/tmp/nix-build-root-6.32.02.drv-0/root-6.32.02/core/newdelete/src/NewDelete.cxx:303:13: error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
   return ::operator new(size, (std::align_val_t)__STDCPP_DEFAULT_NEW_ALIGNMENT__);
            ^
/tmp/nix-build-root-6.32.02.drv-0/root-6.32.02/core/newdelete/src/NewDelete.cxx:303:13: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
1 error generated.
```
is what fails on macOS
