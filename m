From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ice-bar: init at 0.9.0
Date: Thu, 20 Jun 2024 10:02:18 +0000
Message-ID: <317971.rc1647323607@nixpkgs.nixlore.dev>
In-Reply-To: <317971.patch.06d3235f1107@nixpkgs.nixlore.dev>
References: <317971@nixpkgs.nixlore.dev> <317971.patch.06d3235f1107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317971#discussion_r1647323607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/ice-bar/package.nix b/pkgs/by-name/ic/ice-bar/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = " Powerful menu bar manager for macOS";

```suggestion
    description = "Powerful menu bar manager for macOS";
```
