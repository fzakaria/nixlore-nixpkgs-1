From: "qlibp" <qlibp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Mon, 07 Jul 2025 13:11:00 +0000
Message-ID: <409848.c3045033145@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3045033145
X-GitHub-Login: qlibp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

below command works.
```
root@Atlas:/home/xxxx# nix-shell -p git
[nix-shell:/home/xxxxx]# /nix/store/bwk31sg86wnc5fyzq7aijzj141idbl1g-nix-prefetch-git/bin/.nix-prefetch-git-wrapped --fetch-submodules https://github.com/stevearc/overseer.nvim
[nix-shell:/home/xxxxx]# /nix/store/bwk31sg86wnc5fyzq7aijzj141idbl1g-nix-prefetch-git/bin/nix-prefetch-git --fetch-submodules https://github.com/stevearc/overseer.nvim
```

Any idea on why in my previous case not work? env not accessed correctly?
