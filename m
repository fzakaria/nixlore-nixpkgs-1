From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] .
Date: Tue, 22 Apr 2025 17:37:31 +0000
Message-ID: <400759.rc2054558853@nixpkgs.nixlore.dev>
In-Reply-To: <400759.patch.00adb0968ce8@nixpkgs.nixlore.dev>
References: <400759@nixpkgs.nixlore.dev> <400759.patch.00adb0968ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400759#discussion_r2054558853
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edusong/package.nix b/pkgs/by-name/ed/edusong/package.nix
> @@ -6,25 +6,23 @@
> [...]
>      mkdir -p $out/share/fonts/
> -    mv *.ttf $out/share/fonts/
> +    mv eduSong_Unicode*.ttf $out/share/fonts/eduSong_Unicode\(2024年12月\).ttf
>    '';
>  
>    meta = {
> -    description = "The MOE Standard Song Font, a Chinese font by the Ministry of Education, ROC (Taiwan)";
> +    description = "The MOE Song font, a Song-style Chinese character typeface";

Current version of [`pkg/README.md`](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes) forbids `meta.description` starting with an article.

```suggestion
    description = "MOE Song font, a Song-style Chinese character typeface";
```
