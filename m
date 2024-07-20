From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applet-window-buttons6: init at 0.13.0
Date: Sat, 20 Jul 2024 15:17:51 +0000
Message-ID: <328324.rc1685467226@nixpkgs.nixlore.dev>
In-Reply-To: <328324@nixpkgs.nixlore.dev>
References: <328324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328324#discussion_r1685467226
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/applet-window-buttons/default.nix b/pkgs/kde/third-party/applet-window-buttons/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    kdecoration
> +    libplasma
> +  ];
> +
> +  meta = with lib; {
> +    description = "Plasma 6 applet in order to show window buttons in your panels";
> +    homepage = "https://github.com/moodyhunter/applet-window-buttons6";
> +    license = licenses.gpl2Plus;

I'm pretty sure it's `gpl2Only`?
