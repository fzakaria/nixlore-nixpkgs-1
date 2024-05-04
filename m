From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.11.0 -> 2.11.3
Date: Sat, 04 May 2024 17:20:32 +0000
Message-ID: <309042.c2094310369@nixpkgs.nixlore.dev>
In-Reply-To: <309042@nixpkgs.nixlore.dev>
References: <309042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309042#issuecomment-2094310369
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on x86_64-linux

before:
```
GPU 1: NVIDIA 
GPU 2: AMD  [Integrated]
```
after:
```
GPU 1: NVIDIA GeForce RTX 3060 Lite Hash Rate [Discrete]
GPU 2: AMD Raphael @ 0.60 GHz [Integrated]
```

LGTM
