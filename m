From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rzls_9.0.0-preview.25073.1_=E2=86=92_9.0.0-?= =?utf-8?q?preview.25156.2?=
Date: Sat, 08 Mar 2025 14:26:42 +0000
Message-ID: <388221.c2708308789@nixpkgs.nixlore.dev>
In-Reply-To: <388221@nixpkgs.nixlore.dev>
References: <388221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388221#issuecomment-2708308789
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @corngood helped with some of the packaging issues last time, if you have any ideas?

It seems to build on my local machine after the update script

> ixpkgs on  rzls_update [!2+1] took 33s
> ❯ nix-build -A rzls
> this derivation will be built:
>   /nix/store/zql0j3n25ax0pmkrqazyq79vb9d6i8vp-rzls-9.0.0-preview.25156.2.drv
> this path will be fetched (25.97 MiB download, 133.28 MiB unpacked):
>   /nix/store/1f11dyz8n3ql8gmmszsql02r6ji4cq2m-PowerShell-7.3.3
> copying path '/nix/store/1f11dyz8n3ql8gmmszsql02r6ji4cq2m-PowerShell-7.3.3' from 'https://cache.nixos.org'...
> building '/nix/store/zql0j3n25ax0pmkrqazyq79vb9d6i8vp-rzls-9.0.0-preview.25156.2.drv'...
> Running phase: unpackPhase
> unpacking source archive /nix/store/mn5f6pszsf2smlfal5dl6gilmx6amvk1-source
> source root is source
> Running phase: patchPhase
> Running phase: configureNuget
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> Executing dotnetConfigureHook
> Tool 'powershell' (version '7.3.3') was restored. Available commands: pwsh
> 
> Restore was successful.
>   Determining projects to restore...
>   Restored /build/source/src/Analyzers/Razor.Diagnostics.Analyzers/Razor.Diagnostics.Analyzers.csproj (in 378 ms).
>   Restored /build/source/src/Compiler/Microsoft.CodeAnalysis.Razor.Compiler/src/Microsoft.CodeAnalysis.Razor.Compiler.csproj (in 378 ms).
>   Restored /build/source/src/Shared/Microsoft.AspNetCore.Razor.Utilities.Shared/Microsoft.AspNetCore.Razor.Utilities.Shared.csproj (in 378 ms).
>   Restored /build/source/src/Razor/src/Microsoft.AspNetCore.Razor.ProjectEngineHost/Microsoft.AspNetCore.Razor.ProjectEngineHost.csproj (in 407 ms).
>   Restored /build/source/src/Razor/src/rzls/rzls.csproj (in 415 ms).
>   Restored /build/source/src/Razor/src/Microsoft.AspNetCore.Razor.LanguageServer/Microsoft.AspNetCore.Razor.LanguageServer.csproj (in 499 ms).
>   Restored /build/source/src/Razor/src/Microsoft.CodeAnalysis.Razor.Workspaces/Microsoft.CodeAnalysis.Razor.Workspaces.csproj (in 544 ms).
> Finished dotnetConfigureHook
> Running phase: buildPhase
> Executing dotnetBuildHook
>   Razor.Diagnostics.Analyzers -> /build/source/artifacts/bin/Razor.Diagnostics.Analyzers/Release/netstandard2.0/Razor.Diagnostics.Analyzers.dll
>   Microsoft.AspNetCore.Razor.Utilities.Shared -> /build/source/artifacts/bin/Microsoft.AspNetCore.Razor.Utilities.Shared/Release/net8.0/Microsoft.AspNetCore.Razor.Utilities.Shared.dll
>   Microsoft.CodeAnalysis.Razor.Compiler -> /build/source/artifacts/bin/Microsoft.CodeAnalysis.Razor.Compiler/Release/net8.0/Microsoft.CodeAnalysis.Razor.Compiler.dll
>   Microsoft.AspNetCore.Razor.ProjectEngineHost -> /build/source/artifacts/bin/Microsoft.AspNetCore.Razor.ProjectEngineHost/Release/net8.0/Microsoft.AspNetCore.Razor.ProjectEngineHost.dll
>   Microsoft.CodeAnalysis.Razor.Workspaces -> /build/source/artifacts/bin/Microsoft.CodeAnalysis.Razor.Workspaces/Release/net8.0/Microsoft.CodeAnalysis.Razor.Workspaces.dll
>   Microsoft.AspNetCore.Razor.LanguageServer -> /build/source/artifacts/bin/Microsoft.AspNetCore.Razor.LanguageServer/Release/net8.0/Microsoft.AspNetCore.Razor.LanguageServer.dll
>   rzls -> /build/source/artifacts/bin/rzls/Release/net8.0/linux-x64/rzls.dll
> 
> Build succeeded.
>     0 Warning(s)
>     0 Error(s)
> 
> Time Elapsed 00:00:18.67
> Finished dotnetBuildHook
> Running phase: installPhase
> Executing dotnetInstallHook
>   rzls -> /nix/store/bz5lrn5k4ipvl4nxl6nlqs0ik245ayad-rzls-9.0.0-preview.25156.2/lib/rzls/
> Finished dotnetInstallHook
> Running phase: dotnetFixupHook
> installed wrapper to /nix/store/bz5lrn5k4ipvl4nxl6nlqs0ik245ayad-rzls-9.0.0-preview.25156.2/bin/rzls
> Running phase: fixupPhase
> shrinking RPATHs of ELF executables and libraries in /nix/store/bz5lrn5k4ipvl4nxl6nlqs0ik245ayad-rzls-9.0.0-preview.25156.2
> shrinking /nix/store/bz5lrn5k4ipvl4nxl6nlqs0ik245ayad-rzls-9.0.0-preview.25156.2/lib/rzls/rzls
> checking for references to /build/ in /nix/store/bz5lrn5k4ipvl4nxl6nlqs0ik245ayad-rzls-9.0.0-preview.25156.2...
> patching script interpreter paths in /nix/store/bz5lrn5k4ipvl4nxl6nlqs0ik245ayad-rzls-9.0.0-preview.25156.2
> /nix/store/bz5lrn5k4ipvl4nxl6nlqs0ik245ayad-rzls-9.0.0-preview.25156.2
