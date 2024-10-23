From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.05] Kernel updates for 2024-10-22
Date: Wed, 23 Oct 2024 09:19:56 +0000
Message-ID: <350639.c2431440157@nixpkgs.nixlore.dev>
In-Reply-To: <350639@nixpkgs.nixlore.dev>
References: <350639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350639#issuecomment-2431440157
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the cherry-picked netfilter patch broke the hardened kernel for us.

```
NIX_PATH= nix-build . -A linuxKernel.packages.linux_hardened.kernel
```

should i open a new issue?
