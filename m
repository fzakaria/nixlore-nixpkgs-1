From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.coffea: 2024.1.0 -> 2024.2.1
Date: Sat, 17 Feb 2024 15:28:35 +0000
Message-ID: <281235.rc1493356979@nixpkgs.nixlore.dev>
In-Reply-To: <281235.patch.49c7d4fa14d4@nixpkgs.nixlore.dev>
References: <281235@nixpkgs.nixlore.dev> <281235.patch.49c7d4fa14d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281235#discussion_r1493356979
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix

```
       > FAILED tests/test_2349_growablebuffer_in_numba.py::test_from_data
       > =========== 58 failed, 2659 passed, 35 skipped, 1 xfailed in 29.76s ============
       > /nix/store/jrcd51baalazjfg8s5qjlpkpl9nmqiqx-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/7balrfdm1qvjkmw96mlgayr4nmrxgyrh-python3.11-awkward-2.6.1.drv'.
```


(ofborg on aarch64-linux)
