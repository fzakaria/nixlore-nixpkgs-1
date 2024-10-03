From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyguard: init at 1.6.0
Date: Thu, 03 Oct 2024 16:13:07 +0000
Message-ID: <345032.rc1786498501@nixpkgs.nixlore.dev>
In-Reply-To: <345032.patch.b1153d37e246@nixpkgs.nixlore.dev>
References: <345032@nixpkgs.nixlore.dev> <345032.patch.b1153d37e246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345032#discussion_r1786498501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    lcms2
> +    alsa-lib
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out

```suggestion
    mkdir -p $out/share/applications/
```
