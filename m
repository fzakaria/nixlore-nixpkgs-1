From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskreen: init at 2.0.4
Date: Wed, 24 Jan 2024 03:27:25 +0000
Message-ID: <282044.rc1464253566@nixpkgs.nixlore.dev>
In-Reply-To: <282044.patch.790bdc27c7b9@nixpkgs.nixlore.dev>
References: <282044@nixpkgs.nixlore.dev> <282044.patch.790bdc27c7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282044#discussion_r1464253566
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    mkdir -p $out/bin
> +    ln -s ${finalAttrs.deskreenUnwrapped}/bin/deskreen $out/bin/deskreen
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Deskreen - Turn any device into a secondary screen for your computer";

```suggestion
    description = "Turn any device into a secondary screen for your computer";
```

No self-reference on description
