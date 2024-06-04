From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Tue, 04 Jun 2024 10:24:32 +0000
Message-ID: <316647.rc1625751977@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1625331681@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1625331681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1625751977
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ./enforce-plugin-versions.patch
> +    # Avoid building platform-dependent builds which embed their own JREs
> +    ./platform-independent-only.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    iconConvTools

I guessed as much, since the icon format on Darwin is different
