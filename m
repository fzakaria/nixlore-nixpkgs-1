From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textnets: 0.9.5 -> 0.10.3
Date: Fri, 28 Mar 2025 14:18:45 +0000
Message-ID: <393993.c2761502149@nixpkgs.nixlore.dev>
In-Reply-To: <393993@nixpkgs.nixlore.dev>
References: <393993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393993#issuecomment-2761502149
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some tests are still failing:
```
2025-03-28T13:54:47.8779880Z python3.12-textnets> ============================= test session starts ==============================
2025-03-28T13:54:47.8780300Z python3.12-textnets> platform darwin -- Python 3.12.9, pytest-8.3.5, pluggy-1.5.0
2025-03-28T13:54:47.8783150Z python3.12-textnets> rootdir: /private/tmp/nix-build-python3.12-textnets-0.10.1.drv-0/source
2025-03-28T13:54:47.8783540Z python3.12-textnets> configfile: pyproject.toml
2025-03-28T13:54:47.8783790Z python3.12-textnets> plugins: typeguard-4.4.2
2025-03-28T13:54:47.9493710Z python3.12-textnets> collected 31 items                                                             
2025-03-28T13:54:49.8390540Z python3.12-textnets> tests/test_textnets.py ........................Fatal Python error: Aborted
2025-03-28T13:54:49.8391230Z python3.12-textnets> Thread 0x000000016f9c3000 (most recent call first):
2025-03-28T13:54:49.8391810Z python3.12-textnets>   File "/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/lib/python3.12/threading.py", line 359 in wait
2025-03-28T13:54:49.8392690Z python3.12-textnets>   File "/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/lib/python3.12/threading.py", line 655 in wait
2025-03-28T13:54:49.8393440Z python3.12-textnets>   File "/nix/store/30cbvd71jkpp6aflqnk2rk311z8qbvjh-python3.12-tqdm-4.67.1/lib/python3.12/site-packages/tqdm/_monitor.py", line 60 in run
2025-03-28T13:54:49.8394400Z python3.12-textnets>   File "/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/lib/python3.12/threading.py", line 1075 in _bootstrap_inner
2025-03-28T13:54:49.8395210Z python3.12-textnets>   File "/nix/store/3p3agnh4792y8bgjp0s8xx5bym1ahpks-python3-3.12.9/lib/python3.12/threading.py", line 1032 in _bootstrap
2025-03-28T13:54:49.8395760Z python3.12-textnets> Current thread 0x00000002061c0f80 (most recent call first):
2025-03-28T13:54:49.8396460Z python3.12-textnets>   File "/nix/store/wc016vx1imd7vnr6hwa1l1wy0vwbyqnw-python3.12-matplotlib-3.10.1/lib/python3.12/site-packages/matplotlib/backend_bases.py", line 2654 in create_with_canvas
```
