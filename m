From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.3 -> 1.12.4
Date: Tue, 04 Jun 2024 13:53:52 +0000
Message-ID: <317196.c2147599868@nixpkgs.nixlore.dev>
In-Reply-To: <317196@nixpkgs.nixlore.dev>
References: <317196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317196#issuecomment-2147599868
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
nix shell .#basedpyright -L
cat << EOF > test.py; basedpyright --version; basedpyright test.py
```
```python
import sys

if sys.platform == "win32":
    a = "a" + 1
EOF
```
Output:
```
basedpyright 1.12.4
based on pyright 1.1.365
```
