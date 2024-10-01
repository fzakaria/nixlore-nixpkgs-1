From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Tue, 01 Oct 2024 14:58:49 +0000
Message-ID: <344427.rc1783022910@nixpkgs.nixlore.dev>
In-Reply-To: <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev> <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#discussion_r1783022910
X-GitHub-Login: SuperSandro2000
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

That seems rather arbitrary. I would recommend to just set linux and darwin.
