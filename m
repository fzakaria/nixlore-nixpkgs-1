From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Thu, 12 Jun 2025 21:19:37 +0000
Message-ID: <393261.c2968183649@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#issuecomment-2968183649
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Executing pypaInstallPhase
*** Error compiling '/nix/store/9fdyrfs2ry8kag7sfqw5h3mwjd7agqch-python3.12-atopile-0.9.0/lib/python3.12/site-packages/faebryk/libs/util.py'...
  File "/nix/store/9fdyrfs2ry8kag7sfqw5h3mwjd7agqch-python3.12-atopile-0.9.0/lib/python3.12/site-packages/faebryk/libs/util.py", line 1312
    class FuncSet[T, H: Hashable = int](collections.abc.MutableSet[T]):
                                 ^
SyntaxError: invalid syntax

*** Error compiling '/nix/store/9fdyrfs2ry8kag7sfqw5h3mwjd7agqch-python3.12-atopile-0.9.0/lib/python3.12/site-packages/faebryk/libs/util.py'...
  File "/nix/store/9fdyrfs2ry8kag7sfqw5h3mwjd7agqch-python3.12-atopile-0.9.0/lib/python3.12/site-packages/faebryk/libs/util.py", line 1312
    class FuncSet[T, H: Hashable = int](collections.abc.MutableSet[T]):
                                 ^
SyntaxError: invalid syntax

Successfully installed atopile-0.9.0-cp312-cp312-linux_x86_64.whl
```

there seems to be failures that don't break the build?
