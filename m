From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: only update after official release
Date: Thu, 11 Jul 2024 18:40:40 +0000
Message-ID: <326355.rc1674511577@nixpkgs.nixlore.dev>
In-Reply-To: <326355.patch.61be8d2f6491@nixpkgs.nixlore.dev>
References: <326355@nixpkgs.nixlore.dev> <326355.patch.61be8d2f6491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326355#discussion_r1674511577
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -26,6 +26,9 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "nextcloud-client";
> +  # make sure an official release has been published on
> +  # https://github.com/nextcloud/desktop/releases and re-check the hash

```suggestion
  # https://github.com/nextcloud-releases/desktop/releases and re-check the hash
```
I think this is the more official release location that represents a green light on their self updater.
