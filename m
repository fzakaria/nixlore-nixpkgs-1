From: "Iorvethe" <Iorvethe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klevernotes: init at 1.0.0
Date: Wed, 18 Sep 2024 07:34:26 +0000
Message-ID: <342645.rc1764548520@nixpkgs.nixlore.dev>
In-Reply-To: <342645.rc1764367517@nixpkgs.nixlore.dev>
References: <342645@nixpkgs.nixlore.dev> <342645.rc1764367517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342645#discussion_r1764548520
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/klevernotes/default.nix b/pkgs/kde/misc/klevernotes/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://kde/stable/klevernotes/${version}/klevernotes-${version}.tar.xz";
> +    hash = "sha256-9nXOaa2/DyJO3nXGbnvPaYjXFrVoAgx52th67l5geOU=";
> +  };
> +
> +  extraBuildInputs = [
> +    kio

You’re right, I had an issue with CMake not finding it yesterday, but today’s build without it works fine. Removed it in the last push
