From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymux: init at 1.0
Date: Wed, 27 Mar 2024 09:11:07 +0000
Message-ID: <299286.rc1540717684@nixpkgs.nixlore.dev>
In-Reply-To: <299286.rc1540629187@nixpkgs.nixlore.dev>
References: <299286@nixpkgs.nixlore.dev> <299286.rc1540629187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299286#discussion_r1540717684
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaymux/package.nix b/pkgs/by-name/sw/swaymux/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  buildInputs = [ qt6.qtwayland cmake nlohmann_json qtbase];
> +  nativeBuildInputs = [ cmake qt6.wrapQtAppsHook ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

that is fair i guess, but seeing as this is optional i'll keep it the way i prefer on my package. Static analyzers might have to work harder, but if i can personally read it faster like this then why would i make it easy for the machine and difficult for myself.
