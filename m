From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtalarm: init at 2.5.1
Date: Mon, 09 Sep 2024 11:59:15 +0000
Message-ID: <337732.rc1750126687@nixpkgs.nixlore.dev>
In-Reply-To: <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
References: <337732@nixpkgs.nixlore.dev> <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337732#discussion_r1750126687
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qtalarm/package.nix b/pkgs/by-name/qt/qtalarm/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    libsForQt5.qtbase
> +    libsForQt5.qtmultimedia
> +  ];
> +
> +  installPhase = ''

if stdenv.isDarwin install -Dm755 qtalarm.app -t $out/Applications else ...
