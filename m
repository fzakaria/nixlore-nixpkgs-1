From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.26.2 -> 2.27.0
Date: Fri, 11 Apr 2025 08:25:49 +0000
Message-ID: <397716.c2796203435@nixpkgs.nixlore.dev>
In-Reply-To: <397716@nixpkgs.nixlore.dev>
References: <397716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397716#issuecomment-2796203435
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

geoserver.passthru tests are failing:
```
       >   File "/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/lib/python3.12/contextlib.py", line 137, in __enter__
       >     return next(self.gen)
       >            ^^^^^^^^^^^^^^
       >   File "<string>", line 13, in running_geoserver
       >   File "/nix/store/b1m5n13zgsi9frma53q1vwzvnlyffd88-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 700, in wait_until_succeeds
       >     retry(check_success, timeout)
       >   File "/nix/store/b1m5n13zgsi9frma53q1vwzvnlyffd88-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 183, in retry
       >     raise Exception(f"action timed out after {timeout} seconds")
       > Exception: action timed out after 60 seconds
       For full logs, run 'nix log /nix/store/q47h963kxfy9lblxmlsyxhm65k6iv34g-vm-test-run-geoserver.drv'.
```
