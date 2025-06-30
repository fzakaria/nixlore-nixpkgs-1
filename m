From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: cleanup and enable other Unix platforms
Date: Mon, 30 Jun 2025 04:18:24 +0000
Message-ID: <420855.rc2174182798@nixpkgs.nixlore.dev>
In-Reply-To: <420855.patch.350b666a7332@nixpkgs.nixlore.dev>
References: <420855@nixpkgs.nixlore.dev> <420855.patch.350b666a7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420855#discussion_r2174182798
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
> @@ -44,7 +40,10 @@ stdenv.mkDerivation rec {
>      description = "Spliced Transcripts Alignment to a Reference";
>      homepage = "https://github.com/alexdobin/STAR";
>      license = licenses.gpl3Plus;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];

```suggestion
    platforms = [
      "x86_64-linux"
      "x86_64-darwin"
      "aarch64-linux"
      "aarch64-darwin"
    ];
```
