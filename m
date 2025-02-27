From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-controller: 0.4.8.21 -> 0.5.0
Date: Thu, 27 Feb 2025 19:49:31 +0000
Message-ID: <385590.c2688965701@nixpkgs.nixlore.dev>
In-Reply-To: <385590@nixpkgs.nixlore.dev>
References: <385590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385590#issuecomment-2688965701
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/8yqi800a56hh52b7rbsbp45w6z8g7zb4-sc-controller-0.5.0/bin/..scc-daemon-wrapped-wrapped", line 6, in <module>
    from scc.bin.scc_daemon import main
  File "/nix/store/8yqi800a56hh52b7rbsbp45w6z8g7zb4-sc-controller-0.5.0/lib/python3.12/site-packages/scc/bin/scc_daemon.py", line 5, in <module>
    from scc.sccdaemon import SCCDaemon
  File "/nix/store/8yqi800a56hh52b7rbsbp45w6z8g7zb4-sc-controller-0.5.0/lib/python3.12/site-packages/scc/sccdaemon.py", line 12, in <module>
    from scc.device_monitor import create_device_monitor
  File "/nix/store/8yqi800a56hh52b7rbsbp45w6z8g7zb4-sc-controller-0.5.0/lib/python3.12/site-packages/scc/device_monitor.py", line 11, in <module>
    from ioctl_opt import IOR
ModuleNotFoundError: No module named 'ioctl_opt'
```
It seems to be this [python-ioctl-opt](https://github.com/vpelletier/python-ioctl-opt) package, not already in Nixpkgs.
