From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinit: init at 2.1.1
Date: Sat, 17 Aug 2024 10:11:35 +0000
Message-ID: <329113.rc1720752499@nixpkgs.nixlore.dev>
In-Reply-To: <329113.rc1689340727@nixpkgs.nixlore.dev>
References: <329113@nixpkgs.nixlore.dev> <329113.rc1689340727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329113#discussion_r1720752499
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinit/package.nix b/pkgs/by-name/pi/pinit/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    libgee
> +  ];
> +
> +  meta = {
> +    description = "Pin portable apps to the launcher";
> +    homepage = "https://github.com/ryonakano/pinit";
> +    license = with lib.licenses; [ gpl3Plus cc0 ];
> +    mainProgram = "com.github.ryonakano.pinit";

> So, do we have a consensus here ?

I don't think this is necessary - we already provide mainProgram for the case where the executable is different from the package name. We should respect upstream's decision.
