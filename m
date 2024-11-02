From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpt: updated version from 0.39.3 to 1.0.0-beta.49
Date: Sat, 02 Nov 2024 18:18:37 +0000
Message-ID: <297753.rc1826630970@nixpkgs.nixlore.dev>
In-Reply-To: <297753.patch.6b55b9705b37@nixpkgs.nixlore.dev>
References: <297753@nixpkgs.nixlore.dev> <297753.patch.6b55b9705b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297753#discussion_r1826630970
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kpt/default.nix b/pkgs/applications/networking/cluster/kpt/default.nix
> @@ -2,16 +2,16 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "GoogleContainerTools";
> +    owner = "kptdev";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-vidrKfmP0Lw6EYYufLDxh3ROOJ3hPIusDTI/Hr73NYM=";
> +    hash = "sha256-whqA1ACN7vXSDWVi55/fJKnuBrDCIdOpyDS8KNrhZq0=";

Source hash for `1.0.0-beta.55`

```suggestion
    hash = "sha256-MVrJUsMpt1L56ezy2b2G6Aac9kpe4QgfSosR+PeTuBQ=";
```
