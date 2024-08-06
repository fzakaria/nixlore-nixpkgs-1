From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tproxy: init at 0.8.1
Date: Tue, 06 Aug 2024 17:37:07 +0000
Message-ID: <297045.rc1705897779@nixpkgs.nixlore.dev>
In-Reply-To: <297045.rc1703227333@nixpkgs.nixlore.dev>
References: <297045@nixpkgs.nixlore.dev> <297045.rc1703227333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297045#discussion_r1705897779
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tproxy/package.nix b/pkgs/by-name/tp/tproxy/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI tool to proxy and analyze TCP connections";
> +    homepage = "https://github.com/kevwan/tproxy";
> +    changelog = "https://github.com/kevwan/tproxy/releases/tag/v${version}";

> It's the same as 4915 other packages. If someone actually wants to change it, it really should be documented properly / publicly - this feels like a wrong place as a one-off.

See discussion at https://github.com/NixOS/nixpkgs/issues/277994
