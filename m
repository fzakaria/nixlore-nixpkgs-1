From: "NinjaFB" <NinjaFB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kalgebra: init at 23.08.3
Date: Mon, 04 Dec 2023 09:48:10 +0000
Message-ID: <271424.rc1413614794@nixpkgs.nixlore.dev>
In-Reply-To: <271424.rc1413601363@nixpkgs.nixlore.dev>
References: <271424@nixpkgs.nixlore.dev> <271424.rc1413601363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271424#discussion_r1413614794
X-GitHub-Login: NinjaFB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kalgebra.nix b/pkgs/applications/kde/kalgebra.nix
> @@ -0,0 +1,46 @@
> [...]
> +    plasma-framework
> +  ];
> +
> +  meta = {
> +    homepage = "https://apps.kde.org/kalgebra/";
> +    description = "Graphing calculator";
> +    license = with lib.licenses; [ gpl2 ];
> +    maintainers = with lib.maintainers; [ ninjafb ];

Hi, glancing at the other .nix files in the KDE folder (with a grep command) they don't appear to have a `mainProgram` attribute either so it seems like this would break the established convention. I would also like to thank you for you very punctual reply and help :)
