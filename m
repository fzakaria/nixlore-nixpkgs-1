From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linearmouse: init at 0.10.0
Date: Thu, 22 Aug 2024 09:26:31 +0000
Message-ID: <336421.rc1726693542@nixpkgs.nixlore.dev>
In-Reply-To: <336421.patch.d3d9607a3e3c@nixpkgs.nixlore.dev>
References: <336421@nixpkgs.nixlore.dev> <336421.patch.d3d9607a3e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336421#discussion_r1726693542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook preInstall
> +    mkdir -p "$out/Applications"
> +    mv LinearMouse.app $out/Applications/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "The mouse and trackpad utility for Mac";

```suggestion
    description = "Mouse and trackpad utility for Mac";
```
