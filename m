From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmotor: init at 0.6.0
Date: Sat, 26 Apr 2025 10:25:52 +0000
Message-ID: <398395.rc2061253077@nixpkgs.nixlore.dev>
In-Reply-To: <398395.patch.fb5298593be2@nixpkgs.nixlore.dev>
References: <398395@nixpkgs.nixlore.dev> <398395.patch.fb5298593be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398395#discussion_r2061253077
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmotor/package.nix b/pkgs/by-name/op/openmotor/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/reilleya/openMotor";
> +    description = "An internal ballistics simulator for rocket motor experimenters";

```suggestion
    description = "Internal ballistics simulator for rocket motor experimenters";
```
