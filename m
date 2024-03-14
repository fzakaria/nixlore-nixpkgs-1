From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aida-x: init at 1.1.0
Date: Thu, 14 Mar 2024 19:06:19 +0000
Message-ID: <295513.rc1525369278@nixpkgs.nixlore.dev>
In-Reply-To: <295513.patch.b10a1d9b2130@nixpkgs.nixlore.dev>
References: <295513@nixpkgs.nixlore.dev> <295513.patch.b10a1d9b2130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295513#discussion_r1525369278
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aida-x/package.nix b/pkgs/by-name/ai/aida-x/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  # Dependencies
> +  buildInputs = [ dbus alsaLib libX11 libXext libXrandr libGL ];
> +  # propagatedBuildInputs = [ ];
> +
> +  # Source
> +  src = fetchurl {
> +    url = "https://github.com/AidaDSP/AIDA-X/releases/download/1.1.0/AIDA-X-${version

Please try to build from sources.
