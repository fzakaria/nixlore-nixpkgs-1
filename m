From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Thu, 27 Mar 2025 00:44:13 +0000
Message-ID: <393332.c2756078934@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2756078934
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't seem like I have any vars set like that. here is the full output with --verbose too:

  Click me
```bash
buymymojo@nixos /home/buymymojo > echo $DOTNET_ROOT                                                                                                                                                                            

buymymojo@nixos /home/buymymojo >
```
```bash
buymymojo@nixos /home/buymymojo > echo $dotnet                                                                                                                                                                                  

buymymojo@nixos /home/buymymojo >
```
```bash
buymymojo@nixos /home/buymymojo > echo $DOTNET                                                                                                                                                                                  

buymymojo@nixos /home/buymymojo >
```
```bash
buymymojo@nixos /home/buymymojo > echo $PATH                                                                                                                                                                                    
/run/wrappers/bin /home/buymymojo/.local/share/flatpak/exports/bin /var/lib/flatpak/exports/bin /home/buymymojo/.nix-profile/bin /nix/profile/bin /home/buymymojo/.local/state/nix/profile/bin /etc/profiles/per-user/buymymojo/bin /nix/var/nix/profiles/default/bin /run/current-system/sw/bin /home/buymymojo/bin/
```
```bash
buymymojo@nixos /home/buymymojo > godot --verbose                                                                                                                                                                               

WorkerThreadPool: 24 threads, 7 max low-priority.
Godot Engine v4.4.stable.mono.nixpkgs.4c311cbee - https://godotengine.org
TextServer: Added interface "Dummy"
TextServer: Added interface "ICU / HarfBuzz / Graphite (Built-in)"
JoypadLinux: udev enabled and loaded successfully.
Xshape 1.1 detected.
Xinerama 1.1 detected.
Xrandr 1.6 detected.
Xrender 0.11 detected.
Xinput 2.2 detected.
XInput: Refreshing devices.
XInput: Absolute pointing device: xwayland-pointer:10
XInput: No touch devices found.
Detecting GPUs, set DRI_PRIME in the environment to override GPU detection logic.
Inconsistent value (1) for DRI_PRIME. Should be < 1 (GPU devices count). Using: 0
Only one GPU found, using default.
ScreenSaver: DBus 1.14.10 detected.
FreeDesktopScreenSaver: Acquired screensaver inhibition cookie: 15247
PortalDesktop: DBus 1.14.10 detected.
Using "default" pen tablet driver...
Shader 'CanvasSdfShaderGLES3' SHA256: 8a0edb4b8e1823f1c32f8cdc6bc56a285e7b55ea43a60745f36a8d16a0a6440f
Shader 'SkeletonShaderGLES3' SHA256: b626119f07c6ca8f3aeb228cd5a032cf0a41f0d71f5a533caaadbea34ecfe1fb
Shader 'ParticlesShaderGLES3' SHA256: 93deccaf6af9a4845531ccfcd975e8b7b108b027a861e790de077434688de695
Shader 'ParticlesCopyShaderGLES3' SHA256: 73fd09bb6908b8f7582cf6ed3845490dbc0fa2c6717eb78faa0ab5719db044f6
Shader 'CopyShaderGLES3' SHA256: 0dea242b631f8bff8d7e36aa0f2239069ebb040444c2bc58e848fc1a51618d25
Shader 'CubemapFilterShaderGLES3' SHA256: 794396a2d9cb3f784901659c1f6c0c0b51ca7bce6ec34fd8c7e5bb58a66b7198
Shader 'GlowShaderGLES3' SHA256: b82c4a1814467a19ba1272f5e713df59ed9b2d8251ddb29055dc1e45320a3e10
Shader 'PostShaderGLES3' SHA256: 9a59be0c8fbc367c6a26567719fac80a4d96cadd5b90c81eb0bb7666d728738a
Shader 'FeedShaderGLES3' SHA256: f12e8dec5568a06f0b059abebb4815dfc4bb2a210c7c74cbfdcc9b0f66c27c25
Shader 'CanvasShaderGLES3' SHA256: d0944b0ff1ca1c7f47432ae64d71d5b470d40df2c118cdc46fdbafd00ac66868
Shader 'CanvasOcclusionShaderGLES3' SHA256: 3dade3be94cd5eb2b82a87e08b0ffc9e963f5734de399aaff0e503a1535336a6
Shader 'SceneShaderGLES3' SHA256: ee14bcf827da833d52400c0d2ac2513d87f39addbccadf40ae0608934632b6ca
Shader 'SkyShaderGLES3' SHA256: e32ac381a59a55cc4d2cb22d46022d9814a07ee12947f7c6cff661c7302fe449
OpenGL API 4.6 (Core Profile) Mesa 24.2.8 - Compatibility - Using Device: AMD - AMD Radeon RX 7800 XT (radeonsi, navi32, LLVM 18.1.8, DRM 3.61, 6.13.7)

TextServer: Primary interface set to: "ICU / HarfBuzz / Graphite (Built-in)".
.NET: Initializing module...
ERROR: The host fxr folder does not exist: /nix/store/11v4984z9p3mwbw9i5yx28vn16zv7ags-dotnet-sdk-wrapped-8.0.114/host/fxr.
   at: try_get_path_from_dotnet_root (modules/mono/editor/hostfxr_resolver.cpp:327)
Found hostfxr: /nix/store/670j4m4mwxbf8fjh8zyqrd22sb7ass07-dotnet-sdk-8.0.114/share/dotnet/host/fxr/8.0.14/libhostfxr.so
.NET: hostfxr initialized
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.Globalization.CompareInfo..cctor()
   at System.CultureAwareComparer..cctor()
   at Internal.Runtime.InteropServices.ComponentActivator..cctor()
   at Internal.Runtime.InteropServices.ComponentActivator.LoadAssemblyAndGetFunctionPointer(IntPtr, IntPtr, IntPtr, IntPtr, IntPtr, IntPtr)
fish: Job 1, 'godot --verbose' terminated by signal SIGABRT (Abort)
```
