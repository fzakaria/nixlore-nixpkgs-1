From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapui: 5.7.0 -> 5.7.2
Date: Fri, 31 May 2024 20:52:27 +0000
Message-ID: <313758.rc1622940659@nixpkgs.nixlore.dev>
In-Reply-To: <313758.patch.42197a7c535e@nixpkgs.nixlore.dev>
References: <313758@nixpkgs.nixlore.dev> <313758.patch.42197a7c535e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313758#discussion_r1622940659
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soapui/default.nix b/pkgs/applications/networking/soapui/default.nix
> @@ -46,14 +53,14 @@ stdenv.mkDerivation rec {
> [...]
>      description = "The Most Advanced REST & SOAP Testing Tool in the World";
>      homepage = "https://www.soapui.org/";
> -    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    sourceProvenance = with sourceTypes; [binaryBytecode];
>      license = "SoapUI End User License Agreement";
> -    maintainers = with maintainers; [ gerschtli ];
> +    maintainers = with maintainers; [gerschtli];
>      platforms = platforms.all;

```suggestion
    platforms = platforms.linux; # we don't fetch the dmg yet
```
