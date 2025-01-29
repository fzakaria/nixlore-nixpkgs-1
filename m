From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Wed, 29 Jan 2025 18:14:28 +0000
Message-ID: <377785.c2622488485@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2622488485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`torch-bin` failing with:
```
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcusparseLt.so.0 wanted by /nix/store/1lr2jw9kl3p1kkjshz7ihs8mwgvw556i-python3.12-torch-2.6.0/lib/python3.12/site-packages/torch/lib/libtorch_cuda.so
auto-patchelf failed to find all the required dependencies.
```

cc @SomeoneSerge @ConnorBaker do you know which library needs to be added ?
