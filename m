From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spatialite-gui: rename package and move to pkgs/by-name
Date: Mon, 13 Jan 2025 17:24:32 +0000
Message-ID: <373423.rc1913547396@nixpkgs.nixlore.dev>
In-Reply-To: <373423.patch.4210a20cd04f@nixpkgs.nixlore.dev>
References: <373423@nixpkgs.nixlore.dev> <373423.patch.4210a20cd04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373423#discussion_r1913547396
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1228,6 +1228,7 @@ mapAliases {
>    SP800-90B_EntropyAssessment = sp800-90b-entropyassessment; # Added on 2024-06-12
>    SPAdes = spades; # Added 2024-06-12
>    spark2014 = gnatprove; # Added 2024-02-25
> +  spatialite_gui = throw "spatialite_gui has been renamed to spatialite-gui"; # 2025-01-12;

```suggestion
  spatialite_gui = throw "spatialite_gui has been renamed to spatialite-gui"; # Added 2025-01-12
```
To keep the syntax consistent
