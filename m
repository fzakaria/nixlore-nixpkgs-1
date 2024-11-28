From: "santiagocezar" <santiagocezar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Thu, 28 Nov 2024 21:31:17 +0000
Message-ID: <357152.c2506773341@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2506773341
X-GitHub-Login: santiagocezar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> XWayland is repeatedly crashing in:
> 
> ```
>           #8  0x00007fe66cf25506 disk_cache_has_key (libgallium-24.2.6.so + 0x125506)
>           #9  0x00007fe66d2c1b07 can_skip_compile (libgallium-24.2.6.so + 0x4c1b07)
>           #10 0x00007fe66d2c5375 _mesa_glsl_compile_shader (libgallium-24.2.6.so + 0x4c5375)
>           #11 0x00007fe66d1fb20d _mesa_compile_shader.part.0 (libgallium-24.2.6.so + 0x3fb20d)
> ```

getting the exact same stack trace after upgrading today, also on AMD but without NVIDIA

https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2486633683 did not work either, but i'll try updating the kernel as it is now at 6.6.63 (nope, didn't help).
