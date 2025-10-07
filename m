From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 18:24:10 +0000
Message-ID: <416436.rc2411526229@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408297228@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408297228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411526229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    cp -r opt usr/{share,bin} $out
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
