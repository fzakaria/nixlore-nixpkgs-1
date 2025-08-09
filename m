From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.22.0
Date: Sat, 09 Aug 2025 21:32:26 +0000
Message-ID: <383690.rc2264984956@nixpkgs.nixlore.dev>
In-Reply-To: <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
References: <383690@nixpkgs.nixlore.dev> <383690.patch.7defb628c72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383690#discussion_r2264984956
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    cups
> +    libdrm
> +    nspr
> +    nss
> +    mesa
> +  ];
> +
> +  unpackPhase = "dpkg-deb -x $src .";

```suggestion
```
no need
