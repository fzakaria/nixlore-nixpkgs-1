From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Sat, 07 Jun 2025 21:11:31 +0000
Message-ID: <414010.rc2134154701@nixpkgs.nixlore.dev>
In-Reply-To: <414010.rc2134138907@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev> <414010.rc2134138907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#discussion_r2134154701
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = {
> +    description = "Make your screenshots ready for the world";
> +    homepage = "https://github.com/AlexanderVanhee/Gradia";
> +    changelog = "https://github.com/AlexanderVanhee/Gradia/releases/tag/${src.tag}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ Cameo007 ];
> +    mainProgram = "gradia";

> Is `lib.platforms.linux` right then?

sounds right to me. Not sure whether e.g. freebsd has portals, probably not.
