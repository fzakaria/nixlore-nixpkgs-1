From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Mon, 07 Jul 2025 13:27:57 +0000
Message-ID: <409848.c3045149139@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3045149139
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> below command works.
> 
> ```
> root@Atlas:/home/xxxx# nix-shell -p git
> [nix-shell:/home/xxxxx]# /nix/store/bwk31sg86wnc5fyzq7aijzj141idbl1g-nix-prefetch-git/bin/.nix-prefetch-git-wrapped --fetch-submodules https://github.com/stevearc/overseer.nvim
> [nix-shell:/home/xxxxx]# /nix/store/bwk31sg86wnc5fyzq7aijzj141idbl1g-nix-prefetch-git/bin/nix-prefetch-git --fetch-submodules https://github.com/stevearc/overseer.nvim
> ```

I'm assuming you're saying that both of them work. Correct me if I'm wrong


What's interesting is that you have previously wrote that running the script manually did not work:

> I manually test this cmd: `/nix/store/ymdd6n9m3lxybvhxx7d1axdrpp4njy1x-nix-prefetch-git https://github.com/stevearc/conform.nvim.git`
> 
> and get the log:
> 
> ```
> fatal: unable to access 'https://github.com/stevearc/conform.nvim.git/': SSL certificate problem: self-signed certificate in certificate chain
> ```
> 
> I try set & unset all possible SSL related env var, but nothing works. I could make a successful curl to github with server ca-certificates.
> 
> I'm executing this within a container with `sandbox false` option.


What was different in that time?

---

Could you, in one message, write an example for when things for correctly and an example when things are not working?

Sorry for all these requests, but I'm pretty confused as to what's going on here.
