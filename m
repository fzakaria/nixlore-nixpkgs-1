From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: 24.1 -> 24.2
Date: Sun, 07 Jul 2024 03:26:47 +0000
Message-ID: <325157.r2161777703@nixpkgs.nixlore.dev>
In-Reply-To: <325157@nixpkgs.nixlore.dev>
References: <325157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325157#pullrequestreview-2161777703
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/325157

2 packages built:
cloud-init cloud-init.dist
```

```
[nix-shell:~/.cache/nixpkgs-review/pr-325157]$ nix build ./nixpkgs#nixosTests.cloud-init{,-hostname}
warning: Git tree '/home/illustris/.cache/nixpkgs-review/pr-325157/nixpkgs' is dirty
warning: Git tree '/home/illustris/.cache/nixpkgs-review/pr-325157/nixpkgs' is dirty

[nix-shell:~/.cache/nixpkgs-review/pr-325157]$ echo $?
0
```

Reviewed-by: illustris <illustris@users.noreply.github.com>
