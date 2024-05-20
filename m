From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymc: fix hash mismatch
Date: Mon, 20 May 2024 09:40:33 +0000
Message-ID: <313089.c2120072039@nixpkgs.nixlore.dev>
In-Reply-To: <313089@nixpkgs.nixlore.dev>
References: <313089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313089#issuecomment-2120072039
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you show a diff between the two src fods?
```
❯ diff -r /nix/store/3pll919h7jz9m2mgq6n06d6dgm323fhn-source /nix/store/0jazwc70z5dsx79ar5rvci9ssq61yvqs-source
diff '--color=auto' -r /nix/store/3pll919h7jz9m2mgq6n06d6dgm323fhn-source/pymc/_version.py /nix/store/0jazwc70z5dsx79ar5rvci9ssq61yvqs-source/pymc/_version.py
41c41
<     git_refnames = " (HEAD -> main, tag: v5.15.0)"
---
>     git_refnames = " (tag: v5.15.0)"
```
