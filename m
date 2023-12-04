From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kalgebra: init at 23.08.3
Date: Mon, 04 Dec 2023 10:09:27 +0000
Message-ID: <271424.rc1413640869@nixpkgs.nixlore.dev>
In-Reply-To: <271424.rc1413601363@nixpkgs.nixlore.dev>
References: <271424@nixpkgs.nixlore.dev> <271424.rc1413601363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271424#discussion_r1413640869
X-GitHub-Login: drupol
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

Fair enough, then ! Thanks for checking it out! Let's move on :)
