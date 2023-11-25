From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Sat, 25 Nov 2023 17:50:58 +0000
Message-ID: <269686.rc1405186328@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.0c8d85e58c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1405186328
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34897,6 +34899,8 @@ with pkgs;
>  
>    qcomicbook = libsForQt5.callPackage ../applications/graphics/qcomicbook { };
>  
> +  qcustomplot = callPackage ../applications/graphics/qcustomplot { };

```suggestion
  qcustomplot = libsForQt5.callPackage ../applications/graphics/qcustomplot { };
```
