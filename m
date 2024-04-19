From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppins: init at 4.003
Date: Fri, 19 Apr 2024 10:04:55 +0000
Message-ID: <304460.rc1572141067@nixpkgs.nixlore.dev>
In-Reply-To: <304460.patch.a6f0cada9272@nixpkgs.nixlore.dev>
References: <304460@nixpkgs.nixlore.dev> <304460.patch.a6f0cada9272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304460#discussion_r1572141067
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poppins/package.nix b/pkgs/by-name/po/poppins/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    unzip products/Poppins-4.003-GoogleFonts-TTF.zip
> +    unzip products/PoppinsLatin-5.001-Latin-TTF.zip
> +    install -Dm644 *.ttf -t $out/share/fonts/truetype
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Poppins, a Devanagari + Latin family for Google Fonts.";

```suggestion
    description = "A Devanagari + Latin family for Google Fonts";
```
