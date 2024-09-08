From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.vllm: 0.5.3.post1 -> 0.6.0
Date: Sun, 08 Sep 2024 07:37:34 +0000
Message-ID: <340321.c2336582460@nixpkgs.nixlore.dev>
In-Reply-To: <340321@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321#issuecomment-2336582460
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several issues remaining, but first `vllm-flash-attn` is not working:
```
OSError: CUDA_HOME environment variable is not set. Please set it to your CUDA install root.
```

However, I have set `CUDA_HOME`...
