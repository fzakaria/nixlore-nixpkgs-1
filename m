From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl-tests: 2.13.11 -> 2.14.1
Date: Thu, 09 Jan 2025 01:14:43 +0000
Message-ID: <370646.c2579001989@nixpkgs.nixlore.dev>
In-Reply-To: <370646@nixpkgs.nixlore.dev>
References: <370646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370646#issuecomment-2579001989
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
broken = !config.cudaSupport || (mpiSupport && mpi == null);
```
so i think the broken warning is a false alarm
