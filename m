From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marimo: 0.9.1 -> 0.9.9
Date: Mon, 14 Oct 2024 20:48:08 +0000
Message-ID: <348012.c2412303746@nixpkgs.nixlore.dev>
In-Reply-To: <348012@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012#issuecomment-2412303746
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/44myag68l3h65nml7i1vn9mvz1cq62dh-python3.12-pymdown-extensions-10.8.1.drv' failed with exit code 1;
       last 10 log lines:
       >     self.assertTrue(not diff)
       > E   AssertionError: False is not true
       > ----------------------------- Captured stdout call -----------------------------
       > --- Expected
       > +++ Actual
       > @@ -1 +1 @@
       > -<p><img alt="picture" src="file:///C%3A/Some/fake/path/extensions/_assets/bg.png" /></p>+<p><img alt="picture" src="file:C%3A/Some/fake/path/extensions/_assets/bg.png" /></p>
       > =========================== short test summary info ============================
       > FAILED tests/test_extensions/test_pathconverter.py::TestWindowsAbsFileScheme::test_windows_root_conversion - AssertionError: False is not true
       > ================= 1 failed, 530 passed, 1 deselected in 5.23s ==================
       For full logs, run 'nix-store -l /nix/store/44myag68l3h65nml7i1vn9mvz1cq62dh-python3.12-pymdown-extensions-10.8.1.drv'.
error: 1 dependencies of derivation '/nix/store/7kib346bxz8l0yips8rl9hyyjidb458d-python3.12-marimo-0.9.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zkcix562w79fspdmab31987xv2v145mg-review-shell.drv' failed to build

2 packages failed to build:
marimo marimo.dist

6 packages built:
python311Packages.marimo python311Packages.marimo.dist python311Packages.narwhals python311Packages.narwhals.dist python312Packages.narwhals python312Packages.narwhals.dist
```
