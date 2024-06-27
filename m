From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Thu, 27 Jun 2024 11:30:12 +0000
Message-ID: <322461.rc1656969059@nixpkgs.nixlore.dev>
In-Reply-To: <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1656969059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # Dependences base on autoPatchelfHook and nix-locate
> +    gtk3                # libEGL.so.1 libfreetype.so.6 libfontconfig.so.1
> +    alsa-lib            # libasound.so.2
> +    e2fsprogs           # libcom_err
> +    nss                 # libnss3.so libnssutils3.so
> +    libgpg-error        # libgpg-error.so
> +    libjack2            # libjack2.so.0
> +    mesa                # libgbm.so.1

```suggestion
    gtk3
    alsa-lib
    e2fsprogs
    nss
    libgpg-error
    libjack2
    mesa
```
this list can get easily out of date or slightly change over time with package updates. Lets rather not hardcode to many details which then get forgotten when updating the package
