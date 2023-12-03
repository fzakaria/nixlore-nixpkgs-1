From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Sun, 03 Dec 2023 17:03:21 +0000
Message-ID: <263214.rc1413155756@nixpkgs.nixlore.dev>
In-Reply-To: <263214.rc1406390317@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.rc1406390317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1413155756
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [ uthash ];
> +
> +  nativeBuildInputs = [ meson ninja cmake pkg-config ];
> +
> +  mesonBuildType = "release";
> +
> +  mesonFlags = [ "-Dtests=false" ];

https://github.com/NixOS/nixpkgs/pull/271241#issuecomment-1834596148
