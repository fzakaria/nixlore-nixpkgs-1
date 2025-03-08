From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.6.7 -> 1.6.8
Date: Sat, 08 Mar 2025 12:45:28 +0000
Message-ID: <384935.c2708246558@nixpkgs.nixlore.dev>
In-Reply-To: <384935@nixpkgs.nixlore.dev>
References: <384935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384935#issuecomment-2708246558
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test currently fails with
```
vm-test-run-opensnitch> (finished: cleanup, in 0.21 seconds)
vm-test-run-opensnitch> Traceback (most recent call last):
vm-test-run-opensnitch>   File "/nix/store/s9pdxgcnxdqaps6gnx9wk1jh2iaaiwn8-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-opensnitch>     sys.exit(main())
vm-test-run-opensnitch>              ^^^^^^
vm-test-run-opensnitch>   File "/nix/store/s9pdxgcnxdqaps6gnx9wk1jh2iaaiwn8-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 146, in main
vm-test-run-opensnitch>     driver.run_tests()
vm-test-run-opensnitch>   File "/nix/store/s9pdxgcnxdqaps6gnx9wk1jh2iaaiwn8-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 174, in run_tests
vm-test-run-opensnitch>     self.test_script()
vm-test-run-opensnitch>   File "/nix/store/s9pdxgcnxdqaps6gnx9wk1jh2iaaiwn8-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in test_script
vm-test-run-opensnitch>     exec(self.tests, symbols, None)
vm-test-run-opensnitch>   File "<string>", line 5, in <module>
vm-test-run-opensnitch>   File "/nix/store/s9pdxgcnxdqaps6gnx9wk1jh2iaaiwn8-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 673, in fail
vm-test-run-opensnitch>     raise Exception(f"command `{command}` unexpectedly succeeded")
vm-test-run-opensnitch> Exception: command `curl http://server` unexpectedly succeded
```
