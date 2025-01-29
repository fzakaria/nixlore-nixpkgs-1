From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuicam: init at 0.0.2
Date: Wed, 29 Jan 2025 14:08:45 +0000
Message-ID: <377113.rc1933949018@nixpkgs.nixlore.dev>
In-Reply-To: <377113.patch.ba077e0504b1@nixpkgs.nixlore.dev>
References: <377113@nixpkgs.nixlore.dev> <377113.patch.ba077e0504b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377113#discussion_r1933949018
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuicam/package.nix b/pkgs/by-name/tu/tuicam/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    udev
> +    opencv
> +  ];
> +
> +  doCheck = false;
> +

why not run the tests?
