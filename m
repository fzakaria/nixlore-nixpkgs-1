From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 08 Apr 2024 11:57:18 +0000
Message-ID: <284010.rc1555697706@nixpkgs.nixlore.dev>
In-Reply-To: <284010.rc1551321904@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.rc1551321904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1555697706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +      alsa-lib
> +      libxkbcommon
> +      wayland
> +      xorg.libxcb
> +    ]
> +    ++ lib.optionals stdenv.isDarwin (
> +      with darwin.apple_sdk.frameworks;
> +      [

I am not sure what they are doing there but it looks questionable
