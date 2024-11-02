From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Sat, 02 Nov 2024 11:57:35 +0000
Message-ID: <348979.rc1826555739@nixpkgs.nixlore.dev>
In-Reply-To: <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev> <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#discussion_r1826555739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unyaffs/package.nix b/pkgs/by-name/un/unyaffs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D unyaffs -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +

Also would be good to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook, if possible
