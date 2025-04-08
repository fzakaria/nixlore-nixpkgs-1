From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-source: build ringrtc & webrtc from source
Date: Tue, 08 Apr 2025 17:11:55 +0000
Message-ID: <397112.rc2033680273@nixpkgs.nixlore.dev>
In-Reply-To: <397112.rc2033583828@nixpkgs.nixlore.dev>
References: <397112@nixpkgs.nixlore.dev> <397112.rc2033583828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397112#discussion_r2033680273
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/webrtc.nix b/pkgs/by-name/si/signal-desktop-source/webrtc.nix
> @@ -0,0 +1,79 @@
> [...]
> +  buildInputs = [
> +    glib
> +    alsa-lib
> +    pulseaudio
> +  ];
> +
> +  gnFlags = [
> +    ''target_os="linux"''

Let's change the `meta.platforms` to just `linux` then.
