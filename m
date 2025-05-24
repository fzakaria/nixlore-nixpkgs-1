From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-outdated: init at 0.4.1
Date: Sat, 24 May 2025 17:59:19 +0000
Message-ID: <409712.rc2105895645@nixpkgs.nixlore.dev>
In-Reply-To: <409712.patch.359a33fc3220@nixpkgs.nixlore.dev>
References: <409712@nixpkgs.nixlore.dev> <409712.patch.359a33fc3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409712#discussion_r2105895645
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-outdated/package.nix b/pkgs/by-name/ku/kubectl-outdated/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-EbLIsOqg4uQB6ER/H05zaFC6sTxCPIQUZUhRgW1i9KQ=";
> +
> +  subPackages = [ "cmd/outdated" ];
> +
> +  postInstall = ''
> +    mv $out/bin/outdated $out/bin/kubectl-outdated
> +  '';
> +

add nix-update-script and versionCheckHook
