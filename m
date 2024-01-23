From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-periphery: init at 2.4.2
Date: Tue, 23 Jan 2024 15:06:40 +0000
Message-ID: <282375.rc1463422157@nixpkgs.nixlore.dev>
In-Reply-To: <282375.patch.eda0e2250e0a@nixpkgs.nixlore.dev>
References: <282375@nixpkgs.nixlore.dev> <282375.patch.eda0e2250e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282375#discussion_r1463422157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-periphery/package.nix b/pkgs/by-name/c-/c-periphery/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "c-periphery";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-uUSXvMQcntUqD412UWkMif0wLxPhpPdnMb96Pqqh/B4=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/libperiphery.pc.in \
> +      --replace '=''${prefix}/' '=' \

We should try to upstream this
