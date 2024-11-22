From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 09:23:48 +0000
Message-ID: <357946.rc1853590625@nixpkgs.nixlore.dev>
In-Reply-To: <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853590625
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase/package.nix b/pkgs/by-name/ph/phase/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  # Prevent stripping of binaries as it might break PyInstaller's binary
> +  dontStrip = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
