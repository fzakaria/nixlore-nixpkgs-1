From: "benlemasurier" <benlemasurier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar-pulseaudio-control: init at 3.1.1
Date: Wed, 06 Dec 2023 23:37:43 +0000
Message-ID: <272565.rc1418115735@nixpkgs.nixlore.dev>
In-Reply-To: <272565.rc1418082216@nixpkgs.nixlore.dev>
References: <272565@nixpkgs.nixlore.dev> <272565.rc1418082216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272565#discussion_r1418115735
X-GitHub-Login: benlemasurier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mainProgram = "pulseaudio-control";
> +    description = "Polybar module to control PulseAudio devices";
> +    homepage = "https://github.com/marioortizmanero/polybar-pulseaudio-control";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ benlemasurier ];
> +  };
> +}

Thanks, @h7x4 -- appreciate the feedback. 

PR updated. I found documentation a bit sparse on `makeWrapper` but I think I pulled it together from existing examples within nixpkgs. Additional feedback welcome.
