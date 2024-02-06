From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 19:08:16 +0000
Message-ID: <286522.rc1480416906@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478583093@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480416906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/xdg-utils-cxx.nix b/pkgs/by-name/li/libappimage/xdg-utils-cxx.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "Implementation of the FreeDesktop specifications to be used in c++ projects";
> +    homepage = "https://github.com/azubieta/xdg-utils-cxx";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [];

Maybe we should add a plasma/kde maintainer team and just add all the packages to that. Then changing maintainers is also a lot easier. I would be down to be the 2nd or 3rd person in that list if desired.
