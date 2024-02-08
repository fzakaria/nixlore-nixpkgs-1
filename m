From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Thu, 08 Feb 2024 01:14:57 +0000
Message-ID: <283777.c1933211558@nixpkgs.nixlore.dev>
In-Reply-To: <283777@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#issuecomment-1933211558
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure what to make of these test results, and also had to `ctrl+c` at the end because the last test hangs indefinitely. How do these tests look CUDA-side?

They take an absurd amount of time to run, I think. I ran `./run_tests.py --small`, the log is below. It didn't finish because my connection to my desktop was interrupted. But it probably takes at least 5h on a 4090.

https://gist.github.com/ConnorBaker/c2bccc2237f8b4115812cb63049a02fb

It started at

```console
% Wed Feb  7 19:28:30 2024
```

And then my connection timed out a little after a test started at

```console
% Thu Feb  8 00:24:17 2024
```
