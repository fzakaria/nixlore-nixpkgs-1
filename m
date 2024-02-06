From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 20:29:47 +0000
Message-ID: <286522.rc1480498795@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478583093@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480498795
X-GitHub-Login: mjm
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

Sure, you can add me. I don't have a lot of expertise with this stuff yet, but I'm at least an active user of Plasma. And I'd like to keep building my understanding of how this all fits together.
