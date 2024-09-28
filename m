From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.2.6 -> 4.4.2
Date: Sat, 28 Sep 2024 08:26:55 +0000
Message-ID: <344914.r2334968738@nixpkgs.nixlore.dev>
In-Reply-To: <344914@nixpkgs.nixlore.dev>
References: <344914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344914#pullrequestreview-2334968738
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A python3Packages.pyshark` builds start to hang with this PR:

```
============================= test session starts ==============================
platform linux -- Python 3.12.5, pytest-8.3.2, pluggy-1.5.0
rootdir: /build/source
collected 73 items / 1 deselected / 72 selected                                

../tests/capture/test_capture.py .....                                   [  6%]
[...waited hours without more output...]
```

If we can't fix it, I think we should at least turn that hang into a quick fail before merging this PR.
