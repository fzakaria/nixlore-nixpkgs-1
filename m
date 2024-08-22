From: "tusooa" <tusooa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kazv: init at 0.5.0
Date: Thu, 22 Aug 2024 13:04:28 +0000
Message-ID: <334844.rc1727018950@nixpkgs.nixlore.dev>
In-Reply-To: <334844.rc1726617058@nixpkgs.nixlore.dev>
References: <334844@nixpkgs.nixlore.dev> <334844.rc1726617058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334844#discussion_r1727018950
X-GitHub-Login: tusooa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazv/package.nix b/pkgs/by-name/ka/kazv/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cryptopp,
> +  extra-cmake-modules,
> +  immer,
> +  kdePackages,
> +  lager,
> +  libkazv,
> +  nlohmann_json,
> +  olm,

the next release will be using vodozemac and no longer depend on olm.
