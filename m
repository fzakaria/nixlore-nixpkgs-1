From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: remove llvm version patch
Date: Wed, 22 Jan 2025 08:50:21 +0000
Message-ID: <375768.c2606627152@nixpkgs.nixlore.dev>
In-Reply-To: <375768@nixpkgs.nixlore.dev>
References: <375768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375768#issuecomment-2606627152
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
bpftrace


$ nix build --file /nix/store/jcs1y52g4fkvzsfhwbn02vnklrx5yc6l-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-375768/nixpkgs nixpkgs-overlays=/tmp/nix-shell-11555-0/tmpcey66tdw' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-375768/nixpkgs --argstr nixpkgs-config-path
/tmp/nix-shell-11555-0/tmp4yxv_zsc.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-375768/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/375768

--------- Report for 'x86_64-linux' ---------
2 packages built:
bpftrace bpftrace.man
```
