From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Mon, 06 Nov 2023 18:15:59 +0000
Message-ID: <265755.rc1383768425@nixpkgs.nixlore.dev>
In-Reply-To: <265755.rc1383688179@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.rc1383688179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1383768425
X-GitHub-Login: rafaelrc7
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

Hello, I applied this change as requested. However, I would like to ask, what is the difference between "gpl3" and "glp3Only", and when should I use each? Thanks!
