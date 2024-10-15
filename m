From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tanglet: init at 1.6.5
Date: Tue, 15 Oct 2024 21:48:18 +0000
Message-ID: <336681.rc1802056762@nixpkgs.nixlore.dev>
In-Reply-To: <336681.patch.75472e4aed41@nixpkgs.nixlore.dev>
References: <336681@nixpkgs.nixlore.dev> <336681.patch.75472e4aed41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336681#discussion_r1802056762
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangle/package.nix b/pkgs/by-name/ta/tangle/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    comment = "Single player word finding game based on Boggle";
> +    exec = "tanglet";
> +    icon = fetchurl {
> +      url = "https://github.com/gottcode/tanglet/raw/v${version}/icons/hicolor/64x64/apps/tanglet.png";
> +      hash = "sha256-K3mL/GXWKfBU0jV59P3/h6BIojICG85iltv4nrrlEq4=";
> +    };
> +    categories = [ "Game" ];
> +  };

This is not needed, tanglet is already doing it in `CMakeLists.txt`
