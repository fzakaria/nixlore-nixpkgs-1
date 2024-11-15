From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added railsy package
Date: Fri, 15 Nov 2024 08:13:07 +0000
Message-ID: <356092.rc1843357265@nixpkgs.nixlore.dev>
In-Reply-To: <356092.patch.d392db8766a0@nixpkgs.nixlore.dev>
References: <356092@nixpkgs.nixlore.dev> <356092.patch.d392db8766a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356092#discussion_r1843357265
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railsy/default.nix b/pkgs/by-name/ra/railsy/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
> +
> +  meta = with lib; {

`with lib` is deprecated #208242
