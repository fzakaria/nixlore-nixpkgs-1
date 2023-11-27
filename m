From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Mon, 27 Nov 2023 15:38:57 +0000
Message-ID: <269639.c1828075130@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1828075130
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 The `ctranslate2` failure is more interesting:
```
...
ctranslate2> /nix/store/w3jk4a4xwnr19yab6mxn5mzdksqv43mi-cuda_cudart-12.1.105/include/cuda_fp16.hpp:65:10: fatal error: nv/target: No such file or directory
ctranslate2>    65 | #include <nv/target>
...
```
I thought we had an issue open about this, but I couldn't find it
