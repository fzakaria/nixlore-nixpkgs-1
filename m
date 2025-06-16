From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.vllm: 0.9.0.1 -> 0.9.1
Date: Mon, 16 Jun 2025 23:15:32 +0000
Message-ID: <416385.c2978448177@nixpkgs.nixlore.dev>
In-Reply-To: <416385@nixpkgs.nixlore.dev>
References: <416385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416385#issuecomment-2978448177
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416385`
Commit: `2a25eed9f417c313b23fe762b05b768e074f0a60`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.vllm
- python313Packages.vllm.dist

  :white_check_mark: 12 packages built:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.py-libnuma
- python312Packages.py-libnuma.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.xgrammar
- python312Packages.xgrammar.dist
- python313Packages.py-libnuma
- python313Packages.py-libnuma.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist

---

Error logs: `x86_64-linux`

python313Packages.vllm
<pre>    from vllm.config import (BlockSize, CacheConfig, CacheDType, CompilationConfig,
    ...<10 lines>...
                             VllmConfig, get_attr_docs, get_field)
  File "/nix/store/21v5bhx8jr2d2y74346igsqx9945s882-python3.13-vllm-0.9.1/lib/python3.13/site-packages/vllm/config.py", line 238, in <module>
    @config
     ^^^^^^
  File "/nix/store/21v5bhx8jr2d2y74346igsqx9945s882-python3.13-vllm-0.9.1/lib/python3.13/site-packages/vllm/config.py", line 191, in config
    attr_docs = get_attr_docs(cls)
  File "/nix/store/21v5bhx8jr2d2y74346igsqx9945s882-python3.13-vllm-0.9.1/lib/python3.13/site-packages/vllm/config.py", line 146, in get_attr_docs
    cls_node = ast.parse(textwrap.dedent(inspect.getsource(cls))).body[0]
                                         ~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/inspect.py", line 1258, in getsource
    lines, lnum = getsourcelines(object)
                  ~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/inspect.py", line 1240, in getsourcelines
    lines, lnum = findsource(object)
                  ~~~~~~~~~~^^^^^^^^
  File "/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/lib/python3.13/inspect.py", line 1089, in findsource
    raise OSError('source code not available')
OSError: source code not available</pre>
