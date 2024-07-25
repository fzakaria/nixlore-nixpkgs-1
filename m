From: "a1994sc" <a1994sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-dt: init at 0.4.1
Date: Thu, 25 Jul 2024 22:58:24 +0000
Message-ID: <328979.rc1692245715@nixpkgs.nixlore.dev>
In-Reply-To: <328979.rc1692202893@nixpkgs.nixlore.dev>
References: <328979@nixpkgs.nixlore.dev> <328979.rc1692202893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328979#discussion_r1692245715
X-GitHub-Login: a1994sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  doCheck = false;
> +  CGO_ENABLED = 1;
> +
> +  postInstall = ''
> +    install -dm755 $out/helm-dt/bin
> +    mv $out/bin/dt $out/helm-dt/bin/dt
> +    rmdir $out/bin

Indeed, thank you for the code suggestions, working on them well I was researching that
