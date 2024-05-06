From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprnotify: init at version 0.6.2
Date: Mon, 06 May 2024 14:04:52 +0000
Message-ID: <309568.rc1591064440@nixpkgs.nixlore.dev>
In-Reply-To: <309568.patch.f481bb93be2f@nixpkgs.nixlore.dev>
References: <309568@nixpkgs.nixlore.dev> <309568.patch.f481bb93be2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309568#discussion_r1591064440
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprnotify/package.nix b/pkgs/by-name/hy/hyprnotify/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    alsa-lib
> +  ];
> +
> +  vendorHash = "sha256-AZDtaiSNq7em876Q9f+YeDxboqVwA8IE9dDM6zggFXs=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue: #292468
