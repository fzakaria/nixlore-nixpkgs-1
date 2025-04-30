From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] some-sass-language-server: init at 2.1.2
Date: Wed, 30 Apr 2025 13:49:51 +0000
Message-ID: <400904.rc2068709949@nixpkgs.nixlore.dev>
In-Reply-To: <400904.patch.3983e23beb3a@nixpkgs.nixlore.dev>
References: <400904@nixpkgs.nixlore.dev> <400904.patch.3983e23beb3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400904#discussion_r2068709949
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/some-sass-language-server/package.nix b/pkgs/by-name/so/some-sass-language-server/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "2.1.2";
> +
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/some-sass-language-server/-/some-sass-language-server-${version}.tgz";
> +    hash = "sha256-UE69XO0EGle4ubPTBPv5smiNLZvWzKm+BtHSs+KEtvM=";
> +  };
> +
> +  postInstall = ''

done
