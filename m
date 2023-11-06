From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Mon, 06 Nov 2023 17:15:50 +0000
Message-ID: <265755.rc1383691596@nixpkgs.nixlore.dev>
In-Reply-To: <265755.patch.9ed632b074a2@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.patch.9ed632b074a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1383691596
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Prevents swayidle from sleeping while any application is outputting or receiving audio";
> +    homepage = "https://github.com/ErikReider/SwayAudioIdleInhibit";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ rafaelrc ];

```suggestion
    maintainers = with maintainers; [ rafaelrc ];
    mainProgram = "sway-audio-idle-inhibit";
```
