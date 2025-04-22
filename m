From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] .
Date: Tue, 22 Apr 2025 17:28:10 +0000
Message-ID: <400765.rc2054546349@nixpkgs.nixlore.dev>
In-Reply-To: <400765.patch.86c7ce749bd0@nixpkgs.nixlore.dev>
References: <400765@nixpkgs.nixlore.dev> <400765.patch.86c7ce749bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400765#discussion_r2054546349
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduli/package.nix b/pkgs/by-name/ed/eduli/package.nix
> @@ -22,13 +22,9 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    description = "The MOE Li font, a clerical-script-style Chinese character typeface";
>      longDescription = ''
> -      The MOE Li Font is a li (clerical srcipt) font
> -      provided by
> -      the Midistry of Education, Republic of China (Taiwan).
> -      It currently includes 4,808 Chinese characters.
> -      The clerical script (lishu) is an archaic style of Chinese calligraphy.
> +        A clerical-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). Clerical script is also referred to as 隸書, 隶书, or lìshū in Chinese; lệ thư or chữ lệ in Vietnamese; 예서, 隸書, or yeseo in Korean; 隷書体, れいしょたい, or reishotai in Japanese.

```suggestion
      A clerical-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan).
      Clerical script is also referred to as 隸書, 隶书, or lìshū in Chinese; lệ thư or chữ lệ in Vietnamese; 예서, 隸書, or yeseo in Korean; 隷書体, れいしょたい, or reishotai in Japanese.
```
