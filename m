From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angryoxide: init at 0.8.28
Date: Thu, 12 Dec 2024 20:33:58 +0000
Message-ID: <329021.rc1882848550@nixpkgs.nixlore.dev>
In-Reply-To: <329021.patch.5aa70730efad@nixpkgs.nixlore.dev>
References: <329021@nixpkgs.nixlore.dev> <329021.patch.5aa70730efad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329021#discussion_r1882848550
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angryoxide/package.nix b/pkgs/by-name/an/angryoxide/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.isLinux [
> +      wayland
> +    ];
> +
> +  meta = {
> +    description = "802.11 Attack Tool";
> +    homepage = "https://github.com/Ragnt/AngryOxide/";

Could you also add a `changelog = ` attribute?
