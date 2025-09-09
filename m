From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.22.0
Date: Tue, 09 Sep 2025 21:42:18 +0000
Message-ID: <383690.rc2334882495@nixpkgs.nixlore.dev>
In-Reply-To: <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
References: <383690@nixpkgs.nixlore.dev> <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383690#discussion_r2334882495
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    hash = "sha256-5atLi9oXHoo0q1b/NHMC4bciFTQPWvD2xJkYEW8374w=";
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +  name = "foxglove-${version}";
> +
> +  system = "x86_64-linux";

```suggestion
```

This attribute is not necessary.
