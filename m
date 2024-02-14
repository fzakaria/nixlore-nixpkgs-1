From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.17.2 -> 1.17.3
Date: Wed, 14 Feb 2024 04:27:01 +0000
Message-ID: <288699.c1943063254@nixpkgs.nixlore.dev>
In-Reply-To: <288699@nixpkgs.nixlore.dev>
References: <288699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288699#issuecomment-1943063254
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-288699]$ NIXPKGS_ALLOW_UNFREE=1 nix-build ./nixpkgs/ -A nixosTests.consul
/nix/store/vwmahxdq0ixl5lazry8bicd18cfgf7jz-vm-test-run-consul
```
