From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Thu, 21 Nov 2024 09:32:56 +0000
Message-ID: <266274.rc1851679058@nixpkgs.nixlore.dev>
In-Reply-To: <266274.patch.5177bf330e11@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev> <266274.patch.5177bf330e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#discussion_r1851679058
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufetch/package.nix b/pkgs/by-name/uf/ufetch/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-1LtVCJrkdI2AUdF5d/OBCoSqjlbZI810cxtcuOs/YWs=";
> +  };
> +
> +  patches = [ ./0001-optimize-packages-command.patch ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 ufetch-nixos $out/bin/ufetch

I think it would be good to install the other variants too. nixpkgs can also be used on other distros.
