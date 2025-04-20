From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lnkparse3: 1.5.1 -> 1.5.2
Date: Sun, 20 Apr 2025 02:05:56 +0000
Message-ID: <400034.c2816946309@nixpkgs.nixlore.dev>
In-Reply-To: <400034@nixpkgs.nixlore.dev>
References: <400034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400034#issuecomment-2816946309
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Repacking wheel as ./donpapi-1.2.0-py3-none-any.whl...OK
       > /private/tmp/nix-build-donpapi-1.2.0.drv-0/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for donpapi-1.2.0-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Traceback (most recent call last):
       >   File "<frozen runpy>", line 198, in _run_module_as_main
       >   File "<frozen runpy>", line 88, in _run_code
       >   File "/nix/store/ppvfn5l9dj54vkrbyjgfbm6gywbznxyg-python3.12-installer-0.7.0/lib/python3.12/site-packages/installer/__main__.py", line 98, in <module>
       >     _main(sys.argv[1:], "python -m installer")
       >   File "/nix/store/ppvfn5l9dj54vkrbyjgfbm6gywbznxyg-python3.12-installer-0.7.0/lib/python3.12/site-packages/installer/__main__.py", line 94, in _main
       >     installer.install(source, destination, {})
       >   File "/nix/store/ppvfn5l9dj54vkrbyjgfbm6gywbznxyg-python3.12-installer-0.7.0/lib/python3.12/site-packages/installer/_core.py", line 87, in install
       >     record = destination.write_script(
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ppvfn5l9dj54vkrbyjgfbm6gywbznxyg-python3.12-installer-0.7.0/lib/python3.12/site-packages/installer/destinations.py", line 230, in write_script
       >     entry = self.write_to_fs(
       >             ^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ppvfn5l9dj54vkrbyjgfbm6gywbznxyg-python3.12-installer-0.7.0/lib/python3.12/site-packages/installer/destinations.py", line 167, in write_to_fs
       >     raise FileExistsError(message)
       > FileExistsError: File already exists: /nix/store/7hjrcbrgp1ph5cf3nn2szxlgj2aksrf2-donpapi-1.2.0/bin/donpapi
       For full logs, run:
         nix log /nix/store/hhvh75jxd93cs1fbigdrxdiajrmn5cml-donpapi-1.2.0.drv
error: 1 dependencies of derivation '/nix/store/ahn67m7r4ldy3i3ziilqbyjkkzd721p7-review-shell.drv' failed to build

```
