From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oidc-agent: init at 5.1.0
Date: Tue, 16 Jul 2024 11:45:12 +0000
Message-ID: <320214.rc1679247009@nixpkgs.nixlore.dev>
In-Reply-To: <320214.patch.fbe054e363f5@nixpkgs.nixlore.dev>
References: <320214@nixpkgs.nixlore.dev> <320214.patch.fbe054e363f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320214#discussion_r1679247009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oidc-agent/package.nix b/pkgs/by-name/oi/oidc-agent/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cp -r $out/bin/* bin
> +    make install_man PREFIX=$out
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "oidc-agent for managing OpenID Connect tokens on the command line";

```suggestion
    description = "Manage OpenID Connect tokens on the command line";
```
