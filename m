From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Wed, 06 Nov 2024 10:21:37 +0000
Message-ID: <345444.rc1830743923@nixpkgs.nixlore.dev>
In-Reply-To: <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev> <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#discussion_r1830743923
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  preBuild = ''
> +    mkdir -p site/dist
> +    cp -r ${webui}/* site/dist
> +  '';
> +
> +  postInstall = ''
> +    find $out/bin -exec mv {} beszel-{} \;

Are there any "beszel-beszel"?
