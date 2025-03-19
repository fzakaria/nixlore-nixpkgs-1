From: "kreatoo" <kreatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ryubing: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks on aarch64-darwin
Date: Wed, 19 Mar 2025 19:25:15 +0000
Message-ID: <391360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391360
X-GitHub-Login: kreatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I run something along the lines of `nix shell nixpkgs#ryubing` it tries to build ryubing but it fails.

### Steps to reproduce

* Try to install/build the package in any way (eg. `nix shell nixpkgs#ryubing`)

### Expected behaviour

Package building successfully

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kx824xq1q083db31k5sr86630nd0ny61-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configureNuget
@nix { "action": "setPhase", "phase": "configureNuget" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=[?1h=  Determining projects to restore...
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Memory/Ryujinx.Tests.Memory.csproj (in 191 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/ARMeilleure/ARMeilleure.csproj (in 14 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx/Ryujinx.csproj (in 109 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.UI.LocaleGenerator/Ryujinx.UI.LocaleGenerator.csproj (in 28 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Vulkan/Ryujinx.Graphics.Vulkan.csproj (in 14 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.ShaderTools/Ryujinx.ShaderTools.csproj (in 16 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.SDL2.Common/Ryujinx.SDL2.Common.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Memory/Ryujinx.Memory.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Video/Ryujinx.Graphics.Video.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Vic/Ryujinx.Graphics.Vic.csproj (in 13 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Texture/Ryujinx.Graphics.Texture.csproj (in 10 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.GAL/Ryujinx.Graphics.GAL.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Device/Ryujinx.Graphics.Device.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Cpu/Ryujinx.Cpu.csproj (in 12 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Shader/Ryujinx.Graphics.Shader.csproj (in 10 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.OpenGL/Ryujinx.Graphics.OpenGL.csproj (in 12 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec/Ryujinx.Graphics.Nvdec.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Spv.Generator/Spv.Generator.csproj (in 0,7 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.Vp9/Ryujinx.Graphics.Nvdec.Vp9.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.FFmpeg/Ryujinx.Graphics.Nvdec.FFmpeg.csproj (in 10 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Metal/Ryujinx.Graphics.Metal.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests/Ryujinx.Tests.csproj (in 30 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Unicorn/Ryujinx.Tests.Unicorn.csproj (in 1 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Kernel.Generators/Ryujinx.Horizon.Kernel.Generators.csproj (in 5 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Generators/Ryujinx.Horizon.Generators.csproj (in 7 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Common/Ryujinx.Horizon.Common.csproj (in 11 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Input/Ryujinx.Input.csproj (in 13 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Input.SDL2/Ryujinx.Input.SDL2.csproj (in 15 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon/Ryujinx.Horizon.csproj (in 10 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE/Ryujinx.HLE.csproj (in 21 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE.Generators/Ryujinx.HLE.Generators.csproj (in 6 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Metal.SharpMetalExtensions/Ryujinx.Graphics.Metal.SharpMetalExtensions.csproj (in 0,9 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Host1x/Ryujinx.Graphics.Host1x.csproj (in 16 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Gpu/Ryujinx.Graphics.Gpu.csproj (in 16 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.SDL2/Ryujinx.Audio.Backends.SDL2.csproj (in 19 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.OpenAL/Ryujinx.Audio.Backends.OpenAL.csproj (in 16 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Common/Ryujinx.Common.csproj (in 19 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio/Ryujinx.Audio.csproj (in 17 ms).
  Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.SoundIo/Ryujinx.Audio.Backends.SoundIo.csproj (in 16 ms).
[?1h=  Determining projects to restore...
  All projects are up-to-date for restore.
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
[?1h=  Ryujinx.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Common/bin/Release/net9.0/Ryujinx.Common.dll
  Ryujinx.Memory -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Memory/bin/Release/net9.0/Ryujinx.Memory.dll
  ARMeilleure -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/ARMeilleure/bin/Release/net9.0/ARMeilleure.dll
  Ryujinx.Cpu -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Cpu/bin/Release/net9.0/Ryujinx.Cpu.dll
  Ryujinx.Audio -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio/bin/Release/net9.0/Ryujinx.Audio.dll
  Ryujinx.Graphics.Device -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Device/bin/Release/net9.0/Ryujinx.Graphics.Device.dll
  Ryujinx.Graphics.Host1x -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Host1x/bin/Release/net9.0/Ryujinx.Graphics.Host1x.dll
  Ryujinx.Graphics.Video -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Video/bin/Release/net9.0/Ryujinx.Graphics.Video.dll
  Ryujinx.Graphics.Nvdec.FFmpeg -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.FFmpeg/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.FFmpeg.dll
  Ryujinx.Graphics.Nvdec.Vp9 -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.Vp9/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.Vp9.dll
  Ryujinx.Graphics.Texture -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Texture/bin/Release/net9.0/Ryujinx.Graphics.Texture.dll
  Ryujinx.Graphics.Nvdec -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.dll
  Ryujinx.Graphics.Vic -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Vic/bin/Release/net9.0/Ryujinx.Graphics.Vic.dll
  Ryujinx.Horizon.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Common/bin/Release/net9.0/Ryujinx.Horizon.Common.dll
  Ryujinx.Horizon.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Generators/bin/Release/netstandard2.0/Ryujinx.Horizon.Generators.dll
  Ryujinx.Horizon -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon/bin/Release/net9.0/Ryujinx.Horizon.dll
  Spv.Generator -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Spv.Generator/bin/Release/net9.0/Spv.Generator.dll
  Ryujinx.Graphics.Shader -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Shader/bin/Release/net9.0/Ryujinx.Graphics.Shader.dll
  Ryujinx.Graphics.GAL -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.GAL/bin/Release/net9.0/Ryujinx.Graphics.GAL.dll
  Ryujinx.Graphics.Gpu -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Gpu/bin/Release/net9.0/Ryujinx.Graphics.Gpu.dll
  Ryujinx.HLE.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE.Generators/bin/Release/netstandard2.0/Ryujinx.HLE.Generators.dll
  Ryujinx.Horizon.Kernel.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Kernel.Generators/bin/Release/netstandard2.0/Ryujinx.Horizon.Kernel.Generators.dll
  Ryujinx.HLE -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE/bin/Release/net9.0/Ryujinx.HLE.dll
[?1h=[?1h=  Ryujinx.Tests.Memory -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Memory/bin/Release/net9.0/Ryujinx.Tests.Memory.dll
  Ryujinx.Tests.Unicorn -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Unicorn/bin/Release/net9.0/Ryujinx.Tests.Unicorn.dll
[?1h=[?1h=  Ryujinx.Tests -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests/bin/Release/net9.0/Ryujinx.Tests.dll
  Ryujinx.Tests.Unicorn -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Unicorn/bin/Release/net9.0/Ryujinx.Tests.Unicorn.dll
  Ryujinx.HLE -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE/bin/Release/net9.0/Ryujinx.HLE.dll
[?1h=[?1h=  Ryujinx.ShaderTools -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.ShaderTools/bin/Release/net9.0/Ryujinx.ShaderTools.dll
  Ryujinx.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Common/bin/Release/net9.0/Ryujinx.Common.dll
  ARMeilleure -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/ARMeilleure/bin/Release/net9.0/ARMeilleure.dll
  Ryujinx.Graphics.Gpu -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Gpu/bin/Release/net9.0/Ryujinx.Graphics.Gpu.dll
  Ryujinx.Graphics.GAL -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.GAL/bin/Release/net9.0/Ryujinx.Graphics.GAL.dll
  Ryujinx.Graphics.OpenGL -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.OpenGL/bin/Release/net9.0/Ryujinx.Graphics.OpenGL.dll
  Ryujinx.Graphics.Texture -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Texture/bin/Release/net9.0/Ryujinx.Graphics.Texture.dll
  Ryujinx.Graphics.Shader -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Shader/bin/Release/net9.0/Ryujinx.Graphics.Shader.dll
  Ryujinx.Graphics.Nvdec -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.dll
  Ryujinx.Audio -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio/bin/Release/net9.0/Ryujinx.Audio.dll
  Ryujinx.Memory -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Memory/bin/Release/net9.0/Ryujinx.Memory.dll
[?1h=  Ryujinx.Tests.Memory -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Memory/bin/Release/net9.0/Ryujinx.Tests.Memory.dll
  Ryujinx.Cpu -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Cpu/bin/Release/net9.0/Ryujinx.Cpu.dll
  Ryujinx.Graphics.Device -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Device/bin/Release/net9.0/Ryujinx.Graphics.Device.dll
  Ryujinx.Graphics.Host1x -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Host1x/bin/Release/net9.0/Ryujinx.Graphics.Host1x.dll
  Ryujinx.Graphics.Nvdec.Vp9 -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.Vp9/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.Vp9.dll
  Ryujinx.Graphics.Vic -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Vic/bin/Release/net9.0/Ryujinx.Graphics.Vic.dll
  Ryujinx.Graphics.Video -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Video/bin/Release/net9.0/Ryujinx.Graphics.Video.dll
  Ryujinx.Audio.Backends.OpenAL -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.OpenAL/bin/Release/net9.0/Ryujinx.Audio.Backends.OpenAL.dll
  Ryujinx.Audio.Backends.SoundIo -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.SoundIo/bin/Release/net9.0/Ryujinx.Audio.Backends.SoundIo.dll
  Ryujinx.Input -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Input/bin/Release/net9.0/Ryujinx.Input.dll
  Ryujinx.Input -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Input/bin/Release/net9.0/Ryujinx.Input.dll
  Ryujinx.SDL2.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.SDL2.Common/bin/Release/net9.0/Ryujinx.SDL2.Common.dll
  Ryujinx.Input.SDL2 -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Input.SDL2/bin/Release/net9.0/Ryujinx.Input.SDL2.dll
  Ryujinx.SDL2.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.SDL2.Common/bin/Release/net9.0/Ryujinx.SDL2.Common.dll
  Ryujinx.Audio.Backends.SDL2 -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.SDL2/bin/Release/net9.0/Ryujinx.Audio.Backends.SDL2.dll
  Ryujinx.Graphics.Nvdec.FFmpeg -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.FFmpeg/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.FFmpeg.dll
  Building Validation Project for net9.0
    Determining projects to restore...
    Restored /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.BuildValidationTasks/Ryujinx.BuildValidationTasks.csproj (in 29 ms).
    Ryujinx.BuildValidationTasks -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.BuildValidationTasks/bin/Debug/net9.0/Ryujinx.BuildValidationTasks.dll
    Running Validation Project
    Running Locale Validation Task...
    Finished Locale Validation Task!
[?1h=  Ryujinx.Audio.Backends.SDL2 -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.SDL2/bin/Release/net9.0/Ryujinx.Audio.Backends.SDL2.dll
  Ryujinx.Graphics.Vulkan -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Vulkan/bin/Release/net9.0/Ryujinx.Graphics.Vulkan.dll
  Ryujinx.Graphics.OpenGL -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.OpenGL/bin/Release/net9.0/Ryujinx.Graphics.OpenGL.dll
  Ryujinx.Graphics.Metal.SharpMetalExtensions -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Metal.SharpMetalExtensions/bin/Release/net9.0/Ryujinx.Graphics.Metal.SharpMetalExtensions.dll
  Ryujinx.Graphics.Metal -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Metal/bin/Release/net9.0/Ryujinx.Graphics.Metal.dll
  Ryujinx.Input.SDL2 -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Input.SDL2/bin/Release/net9.0/Ryujinx.Input.SDL2.dll
  Ryujinx.Audio.Backends.OpenAL -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio.Backends.OpenAL/bin/Release/net9.0/Ryujinx.Audio.Backends.OpenAL.dll
  Ryujinx.UI.LocaleGenerator -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.UI.LocaleGenerator/bin/Release/netstandard2.0/Ryujinx.UI.LocaleGenerator.dll
[39;49m[93mMSBUILD : Avalonia warning AVLN:0005: XAML resource "avares://Ryujinx/UI/Applet/ProfileSelectorDialog.axaml" won't be reachable via runtime loader, as no public constructor was found [/private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx/Ryujinx.csproj]
[39;49m[39;49m[93mMSBUILD : Avalonia warning AVLN:0005: XAML resource "avares://Ryujinx/UI/Views/Input/LedInputView.axaml" won't be reachable via runtime loader, as no public constructor was found [/private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx/Ryujinx.csproj]
[39;49m[?1h=[?1h=  Ryujinx -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx/bin/Release/net9.0/Ryujinx.dll
[?1h=  Ryujinx.Horizon.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Generators/bin/Release/netstandard2.0/Ryujinx.Horizon.Generators.dll
  Ryujinx.Graphics.Vulkan -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Vulkan/bin/Release/net9.0/Ryujinx.Graphics.Vulkan.dll
  Spv.Generator -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Spv.Generator/bin/Release/net9.0/Spv.Generator.dll
  Ryujinx.UI.LocaleGenerator -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.UI.LocaleGenerator/bin/Release/netstandard2.0/Ryujinx.UI.LocaleGenerator.dll
  Ryujinx.Horizon.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Common/bin/Release/net9.0/Ryujinx.Horizon.Common.dll
  Ryujinx.Horizon -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon/bin/Release/net9.0/Ryujinx.Horizon.dll
  Ryujinx.Horizon.Kernel.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Kernel.Generators/bin/Release/netstandard2.0/Ryujinx.Horizon.Kernel.Generators.dll
  Ryujinx.HLE.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE.Generators/bin/Release/netstandard2.0/Ryujinx.HLE.Generators.dll
  Ryujinx.Graphics.Metal -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Metal/bin/Release/net9.0/Ryujinx.Graphics.Metal.dll
  Ryujinx.Graphics.Metal.SharpMetalExtensions -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Metal.SharpMetalExtensions/bin/Release/net9.0/Ryujinx.Graphics.Metal.SharpMetalExtensions.dll
[39;49m[92m
Build succeeded.
[39;49m
[39;49m[93mMSBUILD : Avalonia warning AVLN:0005: XAML resource "avares://Ryujinx/UI/Applet/ProfileSelectorDialog.axaml" won't be reachable via runtime loader, as no public constructor was found [/private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx/Ryujinx.csproj]
MSBUILD : Avalonia warning AVLN:0005: XAML resource "avares://Ryujinx/UI/Views/Input/LedInputView.axaml" won't be reachable via runtime loader, as no public constructor was found [/private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx/Ryujinx.csproj]
[39;49m[39;49m[93m    2 Warning(s)
[39;49m    0 Error(s)
[39;49m
Time Elapsed 00:00:18.55
[?1h=  Ryujinx.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Common/bin/Release/net9.0/Ryujinx.Common.dll
  Ryujinx.Memory -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Memory/bin/Release/net9.0/Ryujinx.Memory.dll
  ARMeilleure -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/ARMeilleure/bin/Release/net9.0/ARMeilleure.dll
  Ryujinx.Cpu -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Cpu/bin/Release/net9.0/Ryujinx.Cpu.dll
  Ryujinx.Audio -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Audio/bin/Release/net9.0/Ryujinx.Audio.dll
  Ryujinx.Graphics.Device -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Device/bin/Release/net9.0/Ryujinx.Graphics.Device.dll
  Ryujinx.Graphics.Host1x -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Host1x/bin/Release/net9.0/Ryujinx.Graphics.Host1x.dll
  Ryujinx.Graphics.Video -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Video/bin/Release/net9.0/Ryujinx.Graphics.Video.dll
  Ryujinx.Graphics.Nvdec.FFmpeg -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.FFmpeg/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.FFmpeg.dll
  Ryujinx.Graphics.Nvdec.Vp9 -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec.Vp9/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.Vp9.dll
  Ryujinx.Graphics.Texture -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Texture/bin/Release/net9.0/Ryujinx.Graphics.Texture.dll
  Ryujinx.Graphics.Nvdec -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Nvdec/bin/Release/net9.0/Ryujinx.Graphics.Nvdec.dll
  Ryujinx.Graphics.Vic -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Vic/bin/Release/net9.0/Ryujinx.Graphics.Vic.dll
  Ryujinx.Horizon.Common -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Common/bin/Release/net9.0/Ryujinx.Horizon.Common.dll
  Ryujinx.Horizon.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Generators/bin/Release/netstandard2.0/Ryujinx.Horizon.Generators.dll
  Ryujinx.Horizon -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon/bin/Release/net9.0/Ryujinx.Horizon.dll
  Spv.Generator -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Spv.Generator/bin/Release/net9.0/Spv.Generator.dll
  Ryujinx.Graphics.Shader -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Shader/bin/Release/net9.0/Ryujinx.Graphics.Shader.dll
  Ryujinx.Graphics.GAL -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.GAL/bin/Release/net9.0/Ryujinx.Graphics.GAL.dll
  Ryujinx.Graphics.Gpu -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Graphics.Gpu/bin/Release/net9.0/Ryujinx.Graphics.Gpu.dll
  Ryujinx.HLE.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE.Generators/bin/Release/netstandard2.0/Ryujinx.HLE.Generators.dll
  Ryujinx.Horizon.Kernel.Generators -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Horizon.Kernel.Generators/bin/Release/netstandard2.0/Ryujinx.Horizon.Kernel.Generators.dll
  Ryujinx.HLE -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.HLE/bin/Release/net9.0/Ryujinx.HLE.dll
[?1h=  Ryujinx.Tests.Memory -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Memory/bin/Release/net9.0/Ryujinx.Tests.Memory.dll
  Ryujinx.Tests.Unicorn -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests.Unicorn/bin/Release/net9.0/Ryujinx.Tests.Unicorn.dll
[?1h=[?1h=  Ryujinx.Tests -> /private/tmp/nix-build-ryubing-1.2.82.drv-0/source/src/Ryujinx.Tests/bin/Release/net9.0/osx-arm64/Ryujinx.Tests.dll
[39;49m[92m
Build succeeded.
[39;49m    0 Warning(s)
[39;49m    0 Error(s)
[39;49m
Time Elapsed 00:00:02.72
Finished dotnetBuildHook
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing dotnetInstallHook
[?1h=[39;49m[93m/nix/store/6bhgjb6qnh2bxcl5hdnyp67n0qxc9xvg-dotnet-sdk-9.0.200/share/dotnet/sdk/9.0.200/Current/SolutionFile/ImportAfter/Microsoft.NET.Sdk.Solution.targets(36,5): warning NETSDK1194: The "--output" option isn't supported when building a solution. Specifying a solution-level output path results in all projects copying outputs to the same directory, which can lead to inconsistent builds. [/private/tmp/nix-build-ryubing-1.2.82.drv-0/source/Ryujinx.sln]
[39;49m  Ryujinx.Tests -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Tests.Unicorn -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.HLE -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.ShaderTools -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Common -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  ARMeilleure -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Gpu -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.GAL -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.OpenGL -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Texture -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Shader -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Nvdec -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Audio -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Memory -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Tests.Memory -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Cpu -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Device -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Host1x -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Nvdec.Vp9 -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Vic -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Video -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Audio.Backends.OpenAL -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Audio.Backends.SoundIo -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Input -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Input.SDL2 -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.SDL2.Common -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Audio.Backends.SDL2 -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Nvdec.FFmpeg -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Horizon.Generators -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Vulkan -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Spv.Generator -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.UI.LocaleGenerator -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Horizon.Common -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Horizon -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Horizon.Kernel.Generators -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.HLE.Generators -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Metal -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
  Ryujinx.Graphics.Metal.SharpMetalExtensions -> /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/ryubing/
Finished dotnetInstallHook
Running phase: dotnetFixupHook
@nix { "action": "setPhase", "phase": "dotnetFixupHook" }
installed wrapper to /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/bin/Ryujinx
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-ryubing-1.2.82.drv-0/ in /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82...
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh: line 23: patchelf: command not found
patching script interpreter paths in /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82
ERROR: noBrokenSymlinks: the symlink /nix/store/kvwnr51qbpfhpd1swgs4gp6gri181hgi-ryubing-1.2.82/lib/sndio-6/libsndio.so.6 points to a missing target: /nix/store/pg4svpn5lmh2cgfxmq2x183lx0jnhdrw-sndio-1.10.0/lib/libsndio.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@06kellyjac @artemist @Kek5chen 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391360
