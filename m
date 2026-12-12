From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-scene-as-transition: 1.1.1 -> 1.3.1; modernise
Date: Sat, 12 Dec 2026 08:14:24 +0000
Message-ID: <591724.rc4897683076@nixpkgs.nixlore.dev>
In-Reply-To: <591724.rc4874416271@nixpkgs.nixlore.dev>
References: <591724@nixpkgs.nixlore.dev> <591724.rc4874416271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591724#discussion_r4897683076
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ obs-studio ];
> +
> +  postInstall = ''
> +    rm -rf $out/obs-plugins $out/data
> +  '';

oh yeah it definitely can, once @moeleak's big darwin plugin PR goes through I'll fix that up
