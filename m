From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bankstown-lv2: init at 1.1.0
Date: Tue, 23 Jan 2024 11:28:10 +0000
Message-ID: <281307.rc1463131246@nixpkgs.nixlore.dev>
In-Reply-To: <281307.rc1460463320@nixpkgs.nixlore.dev>
References: <281307@nixpkgs.nixlore.dev> <281307.rc1460463320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281307#discussion_r1463131246
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bankstown-lv2/package.nix b/pkgs/by-name/ba/bankstown-lv2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    lv2
> +  ];

True, that was phrased a bit poorly by me. I meant that it does not link against it and merely uses vendored headers to provide the needed C-API to be loadable as an lv2 plugin. Thanks for change and for having a look again yourself :)
