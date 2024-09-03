From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-07-01 -> 8.2-unstable-2024-08-30
Date: Tue, 03 Sep 2024 01:56:03 +0000
Message-ID: <338912.c2325464033@nixpkgs.nixlore.dev>
In-Reply-To: <338912@nixpkgs.nixlore.dev>
References: <338912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338912#issuecomment-2325464033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine. Tested with pijulius' config. No issues so far.

```nix
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/338912

1 package built:
picom-pijulius

$ /nix/store/r992f8xgxqsbizyp409hcmpzf72m6j59-nix-2.18.5/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/user/.cache/nixpkgs-review/pr-338912-3/nixpkgs --argstr nixpkgs-config-path /tmp/tmpqcmu0nyq.nix --argstr attrs-path /home/user/.cache/nixpkgs-review/pr-338912-3/attrs.nix --nix-path 'nixpkgs=/home/user/.cache/nixpkgs-review/pr-338912-3/nixpkgs nixpkgs-overlays=/tmp/tmpsegq_4vr' /nix/store/zjksks2lpr5y4ibpmlq22f5lh7xwzw6j-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
                                                                                                                                                                          
[nix-shell:~/.cache/nixpkgs-review/pr-338912-3]$ picom --config ~/workspace/dev/picom-pijulius/picom.pijulius.conf
```
