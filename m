From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adventure-games-studio: init at 3.6.1.23
Date: Sun, 01 Dec 2024 10:29:02 +0000
Message-ID: <303177.rc1864815690@nixpkgs.nixlore.dev>
In-Reply-To: <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev> <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177#discussion_r1864815690
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adventure-games-studio/package.nix b/pkgs/by-name/ad/adventure-games-studio/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cp usr/bin/ags $out/bin/ags3
> +    cp -r usr/share $out/share
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.adventuregamestudio.co.uk/";
> +    description = "Adventure Game Studio engine (version 3) meant for running adventure games.";

```suggestion
    description = "Engine for running adventure games";
```
Please also add meta.sourceProvenance
