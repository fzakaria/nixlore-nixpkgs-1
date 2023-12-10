From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sun, 10 Dec 2023 20:41:08 +0000
Message-ID: <272997.rc1421813099@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1421813099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    cp $out/bin/dnf-utils $out/bin/reposync
> +    cp $out/bin/dnf-utils $out/bin/repotrack
> +    cp $out/bin/dnf-utils $out/bin/yum-builddep
> +    cp $out/bin/dnf-utils $out/bin/yum-config-manager
> +    cp $out/bin/dnf-utils $out/bin/yum-debug-dump
> +    cp $out/bin/dnf-utils $out/bin/yum-debug-restore
> +    cp $out/bin/dnf-utils $out/bin/yum-groups-manager
> +    cp $out/bin/dnf-utils $out/bin/yumdownloader

We want to use symlinks
