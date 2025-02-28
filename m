From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Fri, 28 Feb 2025 14:26:13 +0000
Message-ID: <379331.rc1975503139@nixpkgs.nixlore.dev>
In-Reply-To: <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev> <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1975503139
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm 0755 network-manager.sh $out/bin/rofi-network-manager

I guess you mean I should add preInstal and postInstall hook, but that's two of postInstall hooks.😀
