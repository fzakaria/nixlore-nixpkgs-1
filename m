From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 18:19:48 +0000
Message-ID: <416436.rc2411516483@nixpkgs.nixlore.dev>
In-Reply-To: <416436.patch.a16cbbed9175@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.patch.a16cbbed9175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411516483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-theme/package.nix b/pkgs/by-name/pl/plasticscm-theme/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp -r opt usr/share $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.plasticscm.com";
> +    description = "A Software Configuration Management system from Unity that tracks changes to source code and any digital asset over time";

```suggestion
    description = "Software Configuration Management system from Unity that tracks changes to source code and any digital asset over time";
```
