From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlux: init at 0.1.8
Date: Thu, 26 Jun 2025 16:32:09 +0000
Message-ID: <420004.rc2169457185@nixpkgs.nixlore.dev>
In-Reply-To: <420004.patch.56ff6a8f45d5@nixpkgs.nixlore.dev>
References: <420004@nixpkgs.nixlore.dev> <420004.patch.56ff6a8f45d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420004#discussion_r2169457185
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlux/package.nix b/pkgs/by-name/hy/hyprlux/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "amadejkastelic";
> +    repo = "Hyprlux";
> +    rev = version;
> +    hash = "sha256-t5IBNLpQ523yOa5zFHH05kpGLHmaCIUo7IVKVZKrq+M=";
> +  };
> +
> +  useFetchCargoVendor = true;

this may not be required anymore? not sure
