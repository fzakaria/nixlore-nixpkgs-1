From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlux: init at 0.1.8
Date: Thu, 26 Jun 2025 23:15:43 +0000
Message-ID: <420004.rc2170230993@nixpkgs.nixlore.dev>
In-Reply-To: <420004.rc2169457185@nixpkgs.nixlore.dev>
References: <420004@nixpkgs.nixlore.dev> <420004.rc2169457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420004#discussion_r2170230993
X-GitHub-Login: 0xda157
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

the only time it's required is when backporting to 24.11, which probably isn't gonna happen with this package.
```suggestion
```
