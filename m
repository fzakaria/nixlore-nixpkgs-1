From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocsinventory-agent: init at 2.10.1
Date: Mon, 30 Oct 2023 12:07:18 +0000
Message-ID: <264172.rc1376094666@nixpkgs.nixlore.dev>
In-Reply-To: <264172.patch.f35eefd3d603@nixpkgs.nixlore.dev>
References: <264172@nixpkgs.nixlore.dev> <264172.patch.f35eefd3d603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264172#discussion_r1376094666
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14657,6 +14657,36 @@ with self; {
> [...]
> +      url = "mirror://cpan/authors/id/B/BD/BDFOY/Mac-PropertyList-1.504.tar.gz";
> +      hash = "sha256-aIl96Yw2j76c22iF1H3qADxG7Ho3MmNSPvZkVwc7eq4=";
> +    };
> +    propagatedBuildInputs = [ XMLEntities ];
> +    meta = {
> +      description = "Work with Mac plists at a low level";
> +      homepage = "https://github.com/briandfoy/mac-propertylist";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];

```suggestion
      license = lib.licenses.artistic2;
```
