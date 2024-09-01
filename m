From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tproxy: init at 0.8.1
Date: Sun, 01 Sep 2024 16:48:33 +0000
Message-ID: <297045.rc1740160747@nixpkgs.nixlore.dev>
In-Reply-To: <297045.rc1703227333@nixpkgs.nixlore.dev>
References: <297045@nixpkgs.nixlore.dev> <297045.rc1703227333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297045#discussion_r1740160747
X-GitHub-Login: SuperSandro2000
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

That's kinda fine. We want a direct link to the change log if possible and we just need to be careful when updating to unstable versions.
