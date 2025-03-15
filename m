From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kirsch: init at 0.6.1
Date: Sat, 15 Mar 2025 19:14:19 +0000
Message-ID: <389868.rc1997241315@nixpkgs.nixlore.dev>
In-Reply-To: <389868.patch.00be5c885857@nixpkgs.nixlore.dev>
References: <389868@nixpkgs.nixlore.dev> <389868.patch.00be5c885857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389868#discussion_r1997241315
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirsch/package.nix b/pkgs/by-name/ki/kirsch/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "kirsch";
> +  version = "0.2.6";
> +
> +  src = fetchzip {
> +    url = "https://github.com/molarmanful/kirsch/releases/download/v${version}/kirsch-release_v${version}.zip";
> +    hash = "sha256-4JUj69qXYOcjOO2HCD37c1QnCL1HlJkofoN3YghgYUc=";
> +  };

why not fetchFromGitHub?
