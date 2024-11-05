From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzportable: init at 2.0.0-indev+20241012190425
Date: Tue, 05 Nov 2024 09:36:10 +0000
Message-ID: <312424.rc1829027095@nixpkgs.nixlore.dev>
In-Reply-To: <312424.patch.831c38e31987@nixpkgs.nixlore.dev>
References: <312424@nixpkgs.nixlore.dev> <312424.patch.831c38e31987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312424#discussion_r1829027095
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcrc/default.nix b/pkgs/development/python-modules/fastcrc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    name = "${pname}-${version}";
> +    hash = "sha256-HSYntwCIHtfAaIdEqw7kofO3lpeYcCiGlafOgI5K7mk=";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A hyper-fast Python module for computing CRC(8, 16, 32, 64) checksum";

```suggestion
    description = "Hyper-fast Python module for computing CRC(8, 16, 32, 64) checksum";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
