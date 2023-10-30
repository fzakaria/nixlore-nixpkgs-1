From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocsinventory-agent: init at 2.10.1
Date: Mon, 30 Oct 2023 12:08:51 +0000
Message-ID: <264172.rc1376096313@nixpkgs.nixlore.dev>
In-Reply-To: <264172.patch.f35eefd3d603@nixpkgs.nixlore.dev>
References: <264172@nixpkgs.nixlore.dev> <264172.patch.f35eefd3d603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264172#discussion_r1376096313
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19665,6 +19711,20 @@ with self; {
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/G/GR/GROUSSE/Parse-EDID-1.0.7.tar.gz";
> +      hash = "sha256-GtwPEFoyGYoqK02lsOD5hfBe/tmc42YZCnkOFl1nW/E=";
> +    };
> +    buildInputs = [ TestWarn ];
> +    meta = {
> +      description = "Extended display identification data (EDID) parser";
> +      license = with lib.licenses; [ gpl3Only ];

```suggestion
      license = lib.licenses.gpl3Plus;
```
