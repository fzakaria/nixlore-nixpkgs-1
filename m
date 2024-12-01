From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bayeux-ml: init at 0.1.14
Date: Sun, 01 Dec 2024 15:13:38 +0000
Message-ID: <345438.c2509810263@nixpkgs.nixlore.dev>
In-Reply-To: <345438@nixpkgs.nixlore.dev>
References: <345438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345438#issuecomment-2509810263
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails at import with:
```
File "/nix/store/f2lbq222i5di5p3kc19fgxsmi0i99sy2-python3.12-dm-tree-0.1.8/lib/python3.12/site-packages/tree/sequence.py", line 19, in <module>
   from tree import _tree
ImportError: /nix/store/f2lbq222i5di5p3kc19fgxsmi0i99sy2-python3.12-dm-tree-0.1.8/lib/python3.12/site-packages/tree/_tree.cpython-312-x86_64-linux-gnu.so: undefined symbol: _ZNK4absl12lts_2024072211string_view5rfindEcm
```
See: https://github.com/NixOS/nixpkgs/issues/345223#issuecomment-2509809415
