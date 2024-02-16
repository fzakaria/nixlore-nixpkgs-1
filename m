From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sagittarius-scheme: 0.9.10 -> 0.9.11
Date: Fri, 16 Feb 2024 09:55:51 +0000
Message-ID: <289088.c1948072942@nixpkgs.nixlore.dev>
In-Reply-To: <289088@nixpkgs.nixlore.dev>
References: <289088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289088#issuecomment-1948072942
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a second thought, I think it needs some downstream patching:

```
[nix-shell:~/.cache/nixpkgs-review/pr-289088]$ find results/sagittarius-scheme/ -type f -name '._*'
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/._compat
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/compat/._r7rs.scm
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/._core
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/core/._inline.scm
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/core/._record
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/core/record/._procedural.scm
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/core/._misc.scm
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/core/._exceptions.scm
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/core/._promise.scm
results/sagittarius-scheme/share/sagittarius/0.9.11/lib/core/._record.scm
....
....
```
