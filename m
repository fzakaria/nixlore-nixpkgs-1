From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuicam: init at 0.0.2
Date: Wed, 29 Jan 2025 15:59:07 +0000
Message-ID: <377113.rc1934156519@nixpkgs.nixlore.dev>
In-Reply-To: <377113.rc1933949018@nixpkgs.nixlore.dev>
References: <377113@nixpkgs.nixlore.dev> <377113.rc1933949018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377113#discussion_r1934156519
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

Yes. Maybe add a comment noting that the test requires specific hardware?
