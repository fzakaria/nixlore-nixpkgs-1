From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: init at 2.6.0
Date: Mon, 05 Feb 2024 08:22:07 +0000
Message-ID: <286446.rc1477809909@nixpkgs.nixlore.dev>
In-Reply-To: <286446.rc1477793288@nixpkgs.nixlore.dev>
References: <286446@nixpkgs.nixlore.dev> <286446.rc1477793288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286446#discussion_r1477809909
X-GitHub-Login: Aleksanaa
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

The main part of this agreement is a disclaimer stating they are not responsible for the losses and infringement caused by users during use, and the rest is to remind users to abide by laws related to copyright protection to avoid infringement on music service providers during use. Therefore, this should not affect distribution of source code with asl20.
