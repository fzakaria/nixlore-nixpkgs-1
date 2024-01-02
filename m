From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.47 -> 3.1.50
Date: Tue, 02 Jan 2024 17:47:23 +0000
Message-ID: <269904.c1874346921@nixpkgs.nixlore.dev>
In-Reply-To: <269904@nixpkgs.nixlore.dev>
References: <269904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269904#issuecomment-1874346921
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. My hunch about LLVM was a combo of 

1) the ghc log showing 

```
| #define sUPPORTED_LLVM_VERSION_MIN (13)
| #define sUPPORTED_LLVM_VERSION_MAX (16)
```

and 2) https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1534715803, which was in the end just a need to change the include directory path names to use only major version numbers.

I'll adjust #278294 to go all the way to 3.1.49.
