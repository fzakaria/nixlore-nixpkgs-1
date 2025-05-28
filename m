From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.airportsdata: 20250224 -> 20250523
Date: Wed, 28 May 2025 23:25:54 +0000
Message-ID: <411407.c2917832268@nixpkgs.nixlore.dev>
In-Reply-To: <411407@nixpkgs.nixlore.dev>
References: <411407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411407#issuecomment-2917832268
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411407`
Commit: `7d87e1fddfe17dddfb6345744c331069df4b67b2`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.vllm
- python313Packages.vllm.dist

  :white_check_mark: 8 packages built:

- python312Packages.airportsdata
- python312Packages.airportsdata.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python313Packages.airportsdata
- python313Packages.airportsdata.dist
- python313Packages.outlines
- python313Packages.outlines.dist

---

Error logs: `x86_64-linux`

vllm
<pre>        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating vllm.egg-info
writing vllm.egg-info/PKG-INFO
writing dependency_links to vllm.egg-info/dependency_links.txt
writing entry points to vllm.egg-info/entry_points.txt
writing requirements to vllm.egg-info/requires.txt
writing top-level names to vllm.egg-info/top_level.txt
writing manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'vllm.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        torch==2.6.0</pre>
