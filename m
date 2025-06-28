From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.51 -> 0.54
Date: Sat, 28 Jun 2025 15:56:40 +0000
Message-ID: <420461.c3015589638@nixpkgs.nixlore.dev>
In-Reply-To: <420461@nixpkgs.nixlore.dev>
References: <420461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420461#issuecomment-3015589638
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420461`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/15945422879

---
### `aarch64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- fusesoc
- fusesoc.dist
- glasgow
- glasgow.dist

  :white_check_mark: 34 packages built:

- mcy
- openroad
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.edalize
- python312Packages.edalize.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.yosys
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.edalize
- python313Packages.edalize.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- yosys (python313Packages.yosys)
- sby
- silice
- yosys-bluespec
- yosys-synlig

---

Error logs: `aarch64-darwin`

glasgow
<pre>                            "--pin-dck", "15", "--columns", "160", "--rows", "144",
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                            "--vblank", "960e-6"])
                            ^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-glasgow-0-unstable-2025-01-26.drv-0/source/software/glasgow/applet/__init__.py", line 286, in assertBuilds
    target.build_plan().get_bitstream()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/private/tmp/nix-build-glasgow-0-unstable-2025-01-26.drv-0/source/software/glasgow/target/hardware.py", line 241, in get_bitstream
    bitstream_data, stdout_data = self.execute(debug=debug)
                                  ~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/private/tmp/nix-build-glasgow-0-unstable-2025-01-26.drv-0/source/software/glasgow/target/hardware.py", line 193, in execute
    raise GatewareBuildError(
        f"gateware build failed with exit code {proc.returncode}; "
        f"re-run `glasgow` without `-q` to view build log")
glasgow.gateware.GatewareBuildError: gateware build failed with exit code 1; re-run `glasgow` without `-q` to view build log

----------------------------------------------------------------------
Ran 263 tests in 213.234s

FAILED (errors=1, skipped=6)</pre>
