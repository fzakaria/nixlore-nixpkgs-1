From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-max-2-fan-control: init at 1.0.0
Date: Wed, 04 Mar 2026 18:23:37 +0000
Message-ID: <366704.rc2885365610@nixpkgs.nixlore.dev>
In-Reply-To: <366704.patch.5f3e996f66d0@nixpkgs.nixlore.dev>
References: <366704@nixpkgs.nixlore.dev> <366704.patch.5f3e996f66d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366704#discussion_r2885365610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/win-max-2-fan-control/default.nix b/pkgs/tools/misc/win-max-2-fan-control/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 dist/Debug/GNU-Linux/winmax2fancontrol $out/bin/winmax2fancontrol
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Fan control for GPD Win Max 2 under Linux ";

```suggestion
    description = "Fan control for GPD Win Max 2 under Linux";
```
