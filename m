From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firedragon: init at 11.20.0-1
Date: Wed, 06 Nov 2024 13:08:16 +0000
Message-ID: <332242.rc1830991420@nixpkgs.nixlore.dev>
In-Reply-To: <332242.rc1829473357@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev> <332242.rc1829473357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242#discussion_r1830991420
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firedragon/default.nix b/pkgs/applications/networking/browsers/firedragon/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      "--enable-jxl"
> +      "--enable-private-components"
> +      "--enable-proxy-bypass-protection"
> +      "--with-app-name=${pname}"
> +      "--with-app-basename=${applicationName}"
> +      "--with-distribution-id=org.garudalinux"
> +      "--with-unsigned-addon-scopes=app,system"
> +    ];

Thanks, fixed! :)
