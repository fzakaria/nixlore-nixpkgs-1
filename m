From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: init at 2.6.0
Date: Mon, 05 Feb 2024 08:04:42 +0000
Message-ID: <286446.rc1477793288@nixpkgs.nixlore.dev>
In-Reply-To: <286446.patch.59e1cf86b47b@nixpkgs.nixlore.dev>
References: <286446@nixpkgs.nixlore.dev> <286446.patch.59e1cf86b47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286446#discussion_r1477793288
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lx-music-desktop/default.nix b/pkgs/applications/audio/lx-music-desktop/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A music software based on Electron and Vue";
> +    homepage = "https://github.com/lyswhut/lx-music-desktop";
> +    license = licenses.asl20;

```suggestion
    license = licenses.unfree;
```

> 本项目基于 [Apache License 2.0](https://github.com/lyswhut/lx-music-desktop/blob/master/LICENSE) 许可证发行，以下协议是对于 Apache License 2.0 的补充，如有冲突，以以下协议为准。

Apache 2.0 with additional restrictions is not Apache 2.0.
