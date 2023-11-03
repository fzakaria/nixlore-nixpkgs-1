From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 9.0.1 -> 10.1.1
Date: Fri, 03 Nov 2023 12:26:23 +0000
Message-ID: <264207.c1792348715@nixpkgs.nixlore.dev>
In-Reply-To: <264207@nixpkgs.nixlore.dev>
References: <264207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264207#issuecomment-1792348715
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see an issue.
```bash
...ew/pr-264207-1]$ ./results/mitmproxy/bin/mitmproxy 
Traceback (most recent call last):
  File "/nix/store/lhi8cp78nipwmirpmng0xj2ac3hbllch-python3.11-mitmproxy-10.1.1/bin/.mitmproxy-wrapped", line 6, in <module>
    from mitmproxy.tools.main import mitmproxy
  File "/nix/store/sf9g8ylrdzzgpkdk8bmzb7qynfpg1wa3-python3.10-mitmproxy-10.1.1/lib/python3.10/site-packages/mitmproxy/tools/main.py", line 15, in <module>
    from mitmproxy import master
  File "/nix/store/sf9g8ylrdzzgpkdk8bmzb7qynfpg1wa3-python3.10-mitmproxy-10.1.1/lib/python3.10/site-packages/mitmproxy/master.py", line 8, in <module>
    from mitmproxy import eventsequence
  File "/nix/store/sf9g8ylrdzzgpkdk8bmzb7qynfpg1wa3-python3.10-mitmproxy-10.1.1/lib/python3.10/site-packages/mitmproxy/eventsequence.py", line 8, in <module>
    from mitmproxy import http
  File "/nix/store/sf9g8ylrdzzgpkdk8bmzb7qynfpg1wa3-python3.10-mitmproxy-10.1.1/lib/python3.10/site-packages/mitmproxy/http.py", line 24, in <module>
    from mitmproxy.net import encoding
  File "/nix/store/sf9g8ylrdzzgpkdk8bmzb7qynfpg1wa3-python3.10-mitmproxy-10.1.1/lib/python3.10/site-packages/mitmproxy/net/encoding.py", line 12, in <module>
    import zstandard as zstd
  File "/nix/store/bsiv3nsbg8p70pz20gnydqbjf8w4gj6n-python3.10-zstandard-0.21.0/lib/python3.10/site-packages/zstandard/__init__.py", line 39, in <module>
    from .backend_c import *  # type: ignore
    ^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'zstandard.backend_c'
```
