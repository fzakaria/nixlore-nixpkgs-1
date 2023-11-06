From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Mon, 06 Nov 2023 08:33:48 +0000
Message-ID: <265755.rc1382930515@nixpkgs.nixlore.dev>
In-Reply-To: <265755.r1714505978@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.r1714505978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1382930515
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sway-audio-idle-inhibit/default.nix b/pkgs/tools/wayland/sway-audio-idle-inhibit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Prevents swayidle from sleeping while any application is outputting or receiving audio";
> +    homepage = "https://github.com/ErikReider/SwayAudioIdleInhibit";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ rafaelrc ];
> +  };

You should add `platforms = platforms.linux`
