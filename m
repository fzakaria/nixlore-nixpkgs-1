From: "float3" <float3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopenxr: init at 1.0.3302
Date: Tue, 13 Feb 2024 21:30:41 +0000
Message-ID: <288670.c1942613262@nixpkgs.nixlore.dev>
In-Reply-To: <288670@nixpkgs.nixlore.dev>
References: <288670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288670#issuecomment-1942613262
X-GitHub-Login: float3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/vls5a2pw82jhh4lriasz3nz0ip6w94l0-python3.11-pyopenxr-1.0.3302.drv' failed with exit code 1;
       last 10 log lines:
       >
       >         ********************************************************************************
       >         Requirements should be satisfied by a PEP 517 installer.
       >         If you are using pip, you can try `pip install --use-pep517`.
       >         ********************************************************************************
       >
       > !!
       >   ir_d = dist.fetch_build_eggs(dist.install_requires)
       > /nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/bin/python3.11: No module named pip
       > error: Command '['/nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/bin/python3.11', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpwcit7_cb', '--quiet', 'PyOpenGL']' returned non-zero exit status 1.
       For full logs, run 'nix log /nix/store/vls5a2pw82jhh4lriasz3nz0ip6w94l0-python3.11-pyopenxr-1.0.3302.drv'.
error: builder for '/nix/store/443jmn400zgd5c0b1agy5g73yjwhfrdl-python3.12-pyopenxr-1.0.3302.drv' failed with exit code 1;
       last 10 log lines:
       >
       >         ********************************************************************************
       >         Requirements should be satisfied by a PEP 517 installer.
       >         If you are using pip, you can try `pip install --use-pep517`.
       >         ********************************************************************************
       >
       > !!
       >   ir_d = dist.fetch_build_eggs(dist.install_requires)
       > /nix/store/y4dxr00qg40pwgxx9nxj61091zk8bsvl-python3-3.12.1/bin/python3.12: No module named pip
       > error: Command '['/nix/store/y4dxr00qg40pwgxx9nxj61091zk8bsvl-python3-3.12.1/bin/python3.12', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmphu443kv5', '--quiet', 'PyOpenGL']' returned non-zero exit status 1.
       For full logs, run 'nix log /nix/store/443jmn400zgd5c0b1agy5g73yjwhfrdl-python3.12-pyopenxr-1.0.3302.drv'.
error: 2 dependencies of derivation '/nix/store/j19pllszmmik44yq2xi4az5nk28y47c3-review-shell.drv' failed to build
```
