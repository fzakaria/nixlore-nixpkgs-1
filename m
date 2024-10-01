From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Tue, 01 Oct 2024 21:11:46 +0000
Message-ID: <344427.rc1783538284@nixpkgs.nixlore.dev>
In-Reply-To: <344427.rc1783022910@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev> <344427.rc1783022910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#discussion_r1783538284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      platforms, so between the ports and emulation you can play Apotris on
> +      almost anything.
> +    '';
> +    homepage = "https://akouzoukos.com/apotris/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ oluceps ];
> +    mainProgram = "Apotris";
> +    inherit (SDL2.meta) platforms;

Why arbitrary? It is very typical of SDL2 apps to run whenever SDL2 does.

Hard-setting to Darwin+Linux is arguably more arbitrary.
