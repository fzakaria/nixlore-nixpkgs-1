From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Thu, 25 Apr 2024 09:51:40 +0000
Message-ID: <278529.rc1579200212@nixpkgs.nixlore.dev>
In-Reply-To: <278529.patch.bceebe8702d0@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.patch.bceebe8702d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1579200212
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rm -rf *.cpp *.h *.pro
> +    cp -aR . "$out/share/guymager/"
> +    makeWrapper $out/share/guymager/guymager $out/bin/guymager
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A forensic imager for media acquisition";

```suggestion
    description = "Forensic imager for media acquisition";
```
