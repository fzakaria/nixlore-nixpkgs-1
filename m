From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Mon, 06 Nov 2023 18:44:20 +0000
Message-ID: <265755.rc1383805450@nixpkgs.nixlore.dev>
In-Reply-To: <265755.rc1383688179@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.rc1383688179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1383805450
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    libpulseaudio wayland wayland-protocols
> +  ];
> +
> +  meta = with lib; {
> +    description = "Prevents swayidle from sleeping while any application is outputting or receiving audio";
> +    homepage = "https://github.com/ErikReider/SwayAudioIdleInhibit";
> +    license = licenses.gpl3;

Sorry for the missing explanation, but the short answer is gpl3 is deprecated (:

See [https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206) for more info.
