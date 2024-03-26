From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymux: init at 1.0
Date: Tue, 26 Mar 2024 20:15:14 +0000
Message-ID: <299286.rc1540038087@nixpkgs.nixlore.dev>
In-Reply-To: <299286.rc1540021470@nixpkgs.nixlore.dev>
References: <299286@nixpkgs.nixlore.dev> <299286.rc1540021470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299286#discussion_r1540038087
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaymux/default.nix b/pkgs/applications/misc/swaymux/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  buildInputs = [ qt6.qtwayland cmake nlohmann_json qtbase];
> +  nativeBuildInputs = [ cmake qt6.wrapQtAppsHook ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

Alright, i added `meta.mainProgram` as well as put parameters and meta entries into alphabetical ordering as suggested.
