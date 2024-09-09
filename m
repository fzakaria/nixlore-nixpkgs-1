From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtalarm: init at 2.5.1
Date: Mon, 09 Sep 2024 12:01:15 +0000
Message-ID: <337732.rc1750129186@nixpkgs.nixlore.dev>
In-Reply-To: <337732.rc1750126687@nixpkgs.nixlore.dev>
References: <337732@nixpkgs.nixlore.dev> <337732.rc1750126687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337732#discussion_r1750129186
X-GitHub-Login: sikmir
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

qtalarm.app is a folder, so use mv instead of install.
