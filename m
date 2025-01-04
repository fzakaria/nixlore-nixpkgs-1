From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve language coverage of passthru.tests for dotnet sdks
Date: Sat, 04 Jan 2025 17:41:49 +0000
Message-ID: <370789.c2571365347@nixpkgs.nixlore.dev>
In-Reply-To: <370789@nixpkgs.nixlore.dev>
References: <370789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370789#issuecomment-2571365347
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which one? I'm sure I tried `dotnet-sdk_6`, but I didn't do all feature levels.

All of them, apparently 😅:
```
these 9 derivations will be built:
  /nix/store/qw4rxwbngl0jwm4ddddl92q0ghpj5168-dotnet-sdk-wrapped-6.0.136-test-console-single-file-fs.drv
  /nix/store/2x20a7ykk087rk7xv199sghfly8sxpz6-dotnet-sdk-wrapped-6.0.136-test-console-single-file-fs-run.drv
  /nix/store/3zq879mgb66py0f62zxn8di76ldvf9qd-dotnet-sdk-wrapped-6.0.136-test-console-run-fs.drv
  /nix/store/67iididxjrvn6y4ln8lh1lqk9kkv1wr3-dotnet-sdk-wrapped-6.0.136-test-console-publish-fs.drv
  /nix/store/hlr5w1ba3k2qvkf64f48bi5sc38is4zs-dotnet-sdk-wrapped-6.0.136-test-console-self-contained-fs.drv
  /nix/store/cwp1j36dh2zlf8ib0kc96j4a96jli9m9-dotnet-sdk-wrapped-6.0.136-test-console-self-contained-fs-run.drv
  /nix/store/hxipn2cqcgj7x83gmjcqzb291zi7fh9p-dotnet-sdk-wrapped-6.0.136-test-web-fs.drv
  /nix/store/lpr7y3nzv09r7vjy5bflx70kwsqbdhzf-dotnet-sdk-wrapped-6.0.136-test-web-fs-run.drv
  /nix/store/yxhw02mqjxysz38gmfdml16jbl2hg1q9-dotnet-sdk-wrapped-6.0.136-test-console-publish-fs-run.drv
building '/nix/store/3zq879mgb66py0f62zxn8di76ldvf9qd-dotnet-sdk-wrapped-6.0.136-test-console-run-fs.drv'...
building '/nix/store/67iididxjrvn6y4ln8lh1lqk9kkv1wr3-dotnet-sdk-wrapped-6.0.136-test-console-publish-fs.drv'...
building '/nix/store/hlr5w1ba3k2qvkf64f48bi5sc38is4zs-dotnet-sdk-wrapped-6.0.136-test-console-self-contained-fs.drv'...
building '/nix/store/qw4rxwbngl0jwm4ddddl92q0ghpj5168-dotnet-sdk-wrapped-6.0.136-test-console-single-file-fs.drv'...
building '/nix/store/hxipn2cqcgj7x83gmjcqzb291zi7fh9p-dotnet-sdk-wrapped-6.0.136-test-web-fs.drv'...
error: builder for '/nix/store/67iididxjrvn6y4ln8lh1lqk9kkv1wr3-dotnet-sdk-wrapped-6.0.136-test-console-publish-fs.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > The template "Console App" was created successfully.
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Microsoft (R) Build Engine version 17.0.4+85d71072f for .NET
       > Copyright (C) Microsoft Corporation. All rights reserved.
       >
       >   Determining projects to restore...
       > /build/test/test.fsproj : error NU1101: Unable to find package FSharp.Core. No packages exist with this id in source(s): _nix
       >   Failed to restore /build/test/test.fsproj (in 77 ms).
       For full logs, run 'nix log /nix/store/67iididxjrvn6y4ln8lh1lqk9kkv1wr3-dotnet-sdk-wrapped-6.0.136-test-console-publish-fs.drv'.
error: builder for '/nix/store/hxipn2cqcgj7x83gmjcqzb291zi7fh9p-dotnet-sdk-wrapped-6.0.136-test-web-fs.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > The template "ASP.NET Core Empty" was created successfully.
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Microsoft (R) Build Engine version 17.0.4+85d71072f for .NET
       > Copyright (C) Microsoft Corporation. All rights reserved.
       >
       >   Determining projects to restore...
       > /build/test/test.fsproj : error NU1101: Unable to find package FSharp.Core. No packages exist with this id in source(s): _nix
       >   Failed to restore /build/test/test.fsproj (in 75 ms).
       For full logs, run 'nix log /nix/store/hxipn2cqcgj7x83gmjcqzb291zi7fh9p-dotnet-sdk-wrapped-6.0.136-test-web-fs.drv'.
error: builder for '/nix/store/hlr5w1ba3k2qvkf64f48bi5sc38is4zs-dotnet-sdk-wrapped-6.0.136-test-console-self-contained-fs.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > The template "Console App" was created successfully.
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Microsoft (R) Build Engine version 17.0.4+85d71072f for .NET
       > Copyright (C) Microsoft Corporation. All rights reserved.
       >
       >   Determining projects to restore...
       > /build/test/test.fsproj : error NU1101: Unable to find package FSharp.Core. No packages exist with this id in source(s): _nix
       >   Failed to restore /build/test/test.fsproj (in 96 ms).
       For full logs, run 'nix log /nix/store/hlr5w1ba3k2qvkf64f48bi5sc38is4zs-dotnet-sdk-wrapped-6.0.136-test-console-self-contained-fs.drv'.
error: builder for '/nix/store/qw4rxwbngl0jwm4ddddl92q0ghpj5168-dotnet-sdk-wrapped-6.0.136-test-console-single-file-fs.drv' failed with exit code 1;
       last 18 log lines:
       > Running phase: unpackPhase
       > The template "Console App" was created successfully.
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Microsoft (R) Build Engine version 17.0.4+85d71072f for .NET
       > Copyright (C) Microsoft Corporation. All rights reserved.
       >
       >   Determining projects to restore...
       > /build/test/test.fsproj : error NU1101: Unable to find package FSharp.Core. No packages exist with this id in source(s): _nix
       >   Failed to restore /build/test/test.fsproj (in 96 ms).
       For full logs, run 'nix log /nix/store/qw4rxwbngl0jwm4ddddl92q0ghpj5168-dotnet-sdk-wrapped-6.0.136-test-console-single-file-fs.drv'.
error: builder for '/nix/store/3zq879mgb66py0f62zxn8di76ldvf9qd-dotnet-sdk-wrapped-6.0.136-test-console-run-fs.drv' failed with exit code 1;
       last 14 log lines:
       > Running phase: unpackPhase
       > The template "Console App" was created successfully.
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       >
       > The build failed. Fix the build errors and run again.
       For full logs, run 'nix log /nix/store/3zq879mgb66py0f62zxn8di76ldvf9qd-dotnet-sdk-wrapped-6.0.136-test-console-run-fs.drv'.
error: 1 dependencies of derivation '/nix/store/cwp1j36dh2zlf8ib0kc96j4a96jli9m9-dotnet-sdk-wrapped-6.0.136-test-console-self-contained-fs-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2x20a7ykk087rk7xv199sghfly8sxpz6-dotnet-sdk-wrapped-6.0.136-test-console-single-file-fs-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lpr7y3nzv09r7vjy5bflx70kwsqbdhzf-dotnet-sdk-wrapped-6.0.136-test-web-fs-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yxhw02mqjxysz38gmfdml16jbl2hg1q9-dotnet-sdk-wrapped-6.0.136-test-console-publish-fs-run.drv' failed to build
error: build of '/nix/store/2x20a7ykk087rk7xv199sghfly8sxpz6-dotnet-sdk-wrapped-6.0.136-test-console-single-file-fs-run.drv', '/nix/store/3zq879mgb66py0f62zxn8di76ldvf9qd-dotnet-sdk-wrapped-6.0.136-test-console-run-fs.drv', '/nix/store/cwp1j36dh2zlf8ib0kc96j4a96jli9m9-dotnet-sdk-wrapped-6.0.136-test-console-self-contained-fs-run.drv', '/nix/store/lpr7y3nzv09r7vjy5bflx70kwsqbdhzf-dotnet-sdk-wrapped-6.0.136-test-web-fs-run.drv', '/nix/store/yxhw02mqjxysz38gmfdml16jbl2hg1q9-dotnet-sdk-wrapped-6.0.136-test-console-publish-fs-run.drv' failed
```
