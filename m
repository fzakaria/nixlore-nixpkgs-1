From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: 0.3.1 -> 0.3.2
Date: Sun, 08 Dec 2024 19:21:38 +0000
Message-ID: <363339.c2526341108@nixpkgs.nixlore.dev>
In-Reply-To: <363339@nixpkgs.nixlore.dev>
References: <363339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363339#issuecomment-2526341108
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs on `aarch64-darwin`: https://paste.glepage.com/raw/spider-bat-gecko

```
tests/test_llama.py .Fatal Python error: Segmentation fault

Current thread 0x00000001f3decf40 (most recent call first):
  File "/private/tmp/nix-build-python3.12-llama-cpp-python-0.3.2.drv-0/source/llama_cpp/_internals.py", line 51 in __init__
  File "/private/tmp/nix-build-python3.12-llama-cpp-python-0.3.2.drv-0/source/llama_cpp/llama.py", line 369 in __init__
  File "/private/tmp/nix-build-python3.12-llama-cpp-python-0.3.2.drv-0/source/tests/test_llama.py", line 23 in test_llama_cpp_tokenization
...
```
