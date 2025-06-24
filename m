From: "qlibp" <qlibp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Tue, 24 Jun 2025 03:04:46 +0000
Message-ID: <409848.c2998633826@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2998633826
X-GitHub-Login: qlibp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates? I encounter similar problems.

I manually test this cmd: 
`/nix/store/ymdd6n9m3lxybvhxx7d1axdrpp4njy1x-nix-prefetch-git https://github.com/stevearc/conform.nvim.git` 

and get the log:
```
fatal: unable to access 'https://github.com/stevearc/conform.nvim.git/': SSL certificate problem: self-signed certificate in certificate chain
```

I try set & unset all possible SSL related env var, but nothing works. I could make a successful curl to github with server ca-certificates.

I'm executing this within a container with `sandbox false` option.
