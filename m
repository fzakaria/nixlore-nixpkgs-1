From: "shinzui" <shinzui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at 1.24.1
Date: Fri, 03 Jan 2025 19:51:08 +0000
Message-ID: <343967.c2569738273@nixpkgs.nixlore.dev>
In-Reply-To: <343967@nixpkgs.nixlore.dev>
References: <343967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343967#issuecomment-2569738273
X-GitHub-Login: shinzui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to install harlequin on `aarch64-darwin`
```
error: builder for '/nix/store/swlpq3bihpgs0v1q68b89khp5cakd2kf-harlequin-1.25.2.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/59fzfh0k0vqg9bqz2xpywcqdcn19k4k0-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/unit_tests/test_s3_tree.py
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built harlequin-1.25.2-py3-none-any.whl
       > Finished creating a wheel...
       > /private/tmp/nix-build-harlequin-1.25.2.drv-0/source/dist /private/tmp/nix-build-harlequin-1.25.2.drv-0/source
       > Unpacking to: unpacked/harlequin-1.25.2...OK
       > Repacking wheel as ./harlequin-1.25.2-py3-none-any.whl...OK
       > /private/tmp/nix-build-harlequin-1.25.2.drv-0/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for harlequin-1.25.2-py3-none-any.whl
       >   - numpy<2.0.0,>=1.26.0 not satisfied by version 2.2.0
       For full logs, run 'nix log /nix/store/swlpq3bihpgs0v1q68b89khp5cakd2kf-harlequin-1.25.2.drv'
  ```
