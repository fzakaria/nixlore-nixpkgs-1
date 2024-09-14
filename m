From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: 4.0.2 -> 4.0.3
Date: Sat, 14 Sep 2024 01:25:58 +0000
Message-ID: <339797.c2350765131@nixpkgs.nixlore.dev>
In-Reply-To: <339797@nixpkgs.nixlore.dev>
References: <339797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339797#issuecomment-2350765131
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pivy> pivy/coin_wrap.cpp:40989:14: error: ‘PyUnicode_GET_SIZE’ was not declared in this scope; did you mean ‘PyDict_GET_SIZE’?
pivy> 40989 |       arg3 = PyUnicode_GET_SIZE(swig_obj[1]);
pivy>       |              ^~~~~~~~~~~~~~~~~~
pivy>       |              PyDict_GET_SIZE
pivy> error: command '/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/g++' failed with exit code 1
```
