From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ray RLlib runtime error - tree.cpython-312-x86_64-linux-gnu.so: undefined symbol
Date: Sun, 01 Dec 2024 15:11:33 +0000
Message-ID: <345223.c2509809415@nixpkgs.nixlore.dev>
In-Reply-To: <345223@nixpkgs.nixlore.dev>
References: <345223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345223#issuecomment-2509809415
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I am seeing this issue currently as I try to package `bayeux-ml`. It fails at import with this:
```
File "/nix/store/f2lbq222i5di5p3kc19fgxsmi0i99sy2-python3.12-dm-tree-0.1.8/lib/python3.12/site-packages/tree/sequence.py", line 19, in <module>
   from tree import _tree
ImportError: /nix/store/f2lbq222i5di5p3kc19fgxsmi0i99sy2-python3.12-dm-tree-0.1.8/lib/python3.12/site-packages/tree/_tree.cpython-312-x86_64-linux-gnu.so: undefined symbol: _ZNK4absl12lts_2024072211string_view5rfindEcm
```
