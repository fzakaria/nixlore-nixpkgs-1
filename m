From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Wed, 22 Oct 2025 17:40:07 +0000
Message-ID: <364133.rc2452841913@nixpkgs.nixlore.dev>
In-Reply-To: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.patch.d03158154119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r2452841913
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  fetchurl,
> +}:
> +appimageTools.wrapType2 rec {
> +  pname = "zoho-mail-desktop";
> +  version = "1.6.7";
> +
> +  src = fetchurl {
> +    url = "https://downloads.zohocdn.com/zmail-desktop/linux/${pname}-lite-x64-v${version}.AppImage";

```suggestion
    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v${version}.AppImage";
```
#277994
