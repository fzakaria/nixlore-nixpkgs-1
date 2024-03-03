From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: fix broken build
Date: Sun, 03 Mar 2024 15:18:31 +0000
Message-ID: <291387.r1913007236@nixpkgs.nixlore.dev>
In-Reply-To: <291387@nixpkgs.nixlore.dev>
References: <291387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291387#pullrequestreview-1913007236
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails to build
```
applying patch /nix/store/aarppjkld0pgh17y1r9i7ljbybyvnrcd-signal_files_as_env_vars.patch
patching file gam/__init__.py
Hunk #1 FAILED at 549.
1 out of 1 hunk FAILED -- saving rejects to file gam/__init__.py.rej
```
