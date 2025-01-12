From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya: 1.0.0-beta.4 -> 1.1.0
Date: Sun, 12 Jan 2025 08:36:16 +0000
Message-ID: <373026.c2585642348@nixpkgs.nixlore.dev>
In-Reply-To: <373026@nixpkgs.nixlore.dev>
References: <373026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373026#issuecomment-2585642348
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Report for 'x86_64-linux' ---------
1 package blacklisted:
nixos-install-tools

2 packages built:
himalaya vimPlugins.himalaya-vim


$ /nix/store/w6wybyfakrgnp1rb0mrj66xlj8118z8c-nix-2.24.11/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/toastal/.cache/nixpkgs-review/pr-373026/nixpkgs --argstr nixpkgs-config-path /tmp/tmpfb5g64f7.nix --argstr attrs-path /home/toastal/.cache/nixpkgs-review/pr-373026/attrs.nix --nix-path 'nixpkgs=/home/toastal/.cache/nixpkgs-review/pr-373026/nixpkgs nixpkgs-overlays=/tmp/tmp7tuo7cj5' /nix/store/kp3g78wf0ybnnqa1q2slp80g1s2vgd9a-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
