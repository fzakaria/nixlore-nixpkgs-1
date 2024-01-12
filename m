From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.cuda: inherit the ready cudaPackages_XX.cuda-samples
Date: Fri, 12 Jan 2024 17:31:02 +0000
Message-ID: <280386.c1889694448@nixpkgs.nixlore.dev>
In-Reply-To: <280386@nixpkgs.nixlore.dev>
References: <280386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280386#issuecomment-1889694448
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker leftover `throw`s:

```
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: autoAddCudaCompatRunpathHook: No cuda_compat for CUDA 11.4
```
