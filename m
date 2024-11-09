From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sat, 09 Nov 2024 08:54:21 +0000
Message-ID: <354700.rc1835319817@nixpkgs.nixlore.dev>
In-Reply-To: <354700.patch.0a5dffa511b9@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.patch.0a5dffa511b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1835319817
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/package.nix b/pkgs/by-name/dw/dwlmsg/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "PREFIX=$(out)"
> +  ];
> +
> +  strictDeps = true;
> +
> +  # required for whitespaces in makeFlags
> +  __structuredAttrs = true;
> +

the meta info is missing for this port see: https://ryantm.github.io/nixpkgs/stdenv/meta/ i think that is required
