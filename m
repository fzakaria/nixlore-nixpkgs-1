From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Fri, 03 May 2024 09:38:03 +0000
Message-ID: <308426.rc1588971502@nixpkgs.nixlore.dev>
In-Reply-To: <308426.patch.78d7178372df@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev> <308426.patch.78d7178372df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1588971502
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-client-bin/package.nix b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://nextcloud.com";
> +    description = "Desktop Client for Nextcloud";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [  ];

```suggestion
    maintainers = [ ];
```
I would suggest you run `nix run nixpkgs#nixpkgs-fmt -- <path-to-package.nix>` in the future.
