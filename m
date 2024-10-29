From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arftracksat: init at 1.0
Date: Tue, 29 Oct 2024 12:39:23 +0000
Message-ID: <288171.rc1820717633@nixpkgs.nixlore.dev>
In-Reply-To: <288171.patch.15a3516073a9@nixpkgs.nixlore.dev>
References: <288171@nixpkgs.nixlore.dev> <288171.patch.15a3516073a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288171#discussion_r1820717633
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arftracksat/package.nix b/pkgs/by-name/ar/arftracksat/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    install -d $out/share/arftracksat/
> +    install -D ../assets/* $out/share/arftracksat/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A graphical satellite tracking software for linux";

```suggestion
    description = "Graphical satellite tracking software for Linux";
```
