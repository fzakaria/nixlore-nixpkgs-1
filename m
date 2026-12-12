From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catacombgl: init at 0.5.7-beta
Date: Sat, 12 Dec 2026 07:57:00 +0000
Message-ID: <590713.rc4897625284@nixpkgs.nixlore.dev>
In-Reply-To: <590713.patch.5527402105b8@nixpkgs.nixlore.dev>
References: <590713@nixpkgs.nixlore.dev> <590713.patch.5527402105b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590713#discussion_r4897625284
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catacombgl/package.nix b/pkgs/by-name/ca/catacombgl/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  meta = {
> +    description = "Source port of Catacomb 3-D and the Catacomb Adventure Series with OpenGL rendering";
> +    homepage = "https://github.com/ArnoAnsems/CatacombGL";
> +    changelog = "https://github.com/ArnoAnsems/CatacombGL/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ keenanweaver ];
> +    platforms = lib.platforms.linux;
> +    mainProgram = "CatacombGL";

we gotta get better at adding lib.teams.gaming :D
