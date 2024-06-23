From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn-365: init at 12.8.2.16969
Date: Sun, 23 Jun 2024 16:51:46 +0000
Message-ID: <318537.rc1650127880@nixpkgs.nixlore.dev>
In-Reply-To: <318537.patch.45dd77ed59a1@nixpkgs.nixlore.dev>
References: <318537@nixpkgs.nixlore.dev> <318537.patch.45dd77ed59a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318537#discussion_r1650127880
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -100,6 +145,11 @@ stdenv.mkDerivation rec {
>      "libQtCore.so.4"
>      "libQtNetwork.so.4"
>      "libQtXml.so.4"
> +    # WPS 365 specific: file manager integration. Not needed
> +    "libnautilus-extension.so.1"
> +    "libcaja-extension.so.1"
> +    # WPS 365 specific: ukylin specific lib. Not needed on NixOS

```suggestion
```
peony is also a file manager like nautilus
