From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wafHook: don't add cross compilation flags
Date: Sat, 11 May 2024 16:47:42 +0000
Message-ID: <310377.c2105952378@nixpkgs.nixlore.dev>
In-Reply-To: <310377@nixpkgs.nixlore.dev>
References: <310377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310377#issuecomment-2105952378
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change fixes cross compilation of the following packages:

> blockhash fomp ganv ndn-cxx mda_lv2 pflask raul saldl

fomp-aarch64-unknown-linux-gnu-1.2.2 fails with a cross related error:
```
/nix/store/gy66lj8qszy07whk7r1cgmihyrppx8gv-waf-setup-hook/nix-support/setup-hook: line 26: python: command not found
```

apart from that lgtm, thanks for the in-depth investigation.
