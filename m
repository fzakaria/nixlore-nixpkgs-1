From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .
Date: Tue, 22 Apr 2025 14:39:27 +0000
Message-ID: <400766.rc2054266462@nixpkgs.nixlore.dev>
In-Reply-To: <400766.patch.e38c29f06c2d@nixpkgs.nixlore.dev>
References: <400766@nixpkgs.nixlore.dev> <400766.patch.e38c29f06c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400766#discussion_r2054266462
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
> @@ -20,12 +20,9 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -    description = "The MOE Standard Kai Font, a Chinese font by the Ministry of Education, ROC (Taiwan)";
> +    description = "The MOE Kai font, a regular-script-style Chinese character typeface";
>      longDescription = ''
> -      The MOE Standard Kai Font is a kai (regular srcipt) font
> -      provided by
> -      the Midistry of Education, Republic of China (Taiwan).
> -      It currently includes 13,076 Chinese characters.
> +        A regular-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). Regular script is also referred to as 楷書, 楷书, kǎishū, 真書, 真书, zhēnshū, 正楷, zhèngkǎi, 楷體, 楷体, kǎitǐ, 正書, 正书, or zhèngshū in Chinese; khải thư in Vietnamese; 楷書, かいしょ, or Kaisho in Japanese.

The extra indentation causes the formatting check to fail.

(You can get the file formatted automatically with `nix develop -c nixfmt pkgs/by-name/edukai/package.nix`)

```suggestion
      A regular-script-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan).
      Regular script is also referred to as 楷書, 楷书, kǎishū, 真書, 真书, zhēnshū, 正楷, zhèngkǎi, 楷體, 楷体, kǎitǐ, 正書, 正书, or zhèngshū in Chinese; khải thư in Vietnamese; 楷書, かいしょ, or Kaisho in Japanese.
```
