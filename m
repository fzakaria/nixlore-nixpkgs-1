From: "tusooa" <tusooa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kazv: init at 0.5.0
Date: Thu, 22 Aug 2024 13:14:07 +0000
Message-ID: <334844.rc1727036694@nixpkgs.nixlore.dev>
In-Reply-To: <334844.patch.cd79c54b93e9@nixpkgs.nixlore.dev>
References: <334844@nixpkgs.nixlore.dev> <334844.patch.cd79c54b93e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334844#discussion_r1727036694
X-GitHub-Login: tusooa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazv/package.nix b/pkgs/by-name/ka/kazv/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    kdePackages.knotifications
> +    lager
> +    libkazv
> +    nlohmann_json
> +    olm
> +    qt6.qtbase
> +    qt6.qtmultimedia
> +    qt6.qtwayland

qtimageformats is a recommended runtime dependency, without which it cannot display certain images like webp.
