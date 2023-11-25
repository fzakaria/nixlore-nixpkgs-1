From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: 0.2.0 -> 1.1.0
Date: Sat, 25 Nov 2023 08:18:29 +0000
Message-ID: <269434.rc1404798152@nixpkgs.nixlore.dev>
In-Reply-To: <269434.patch.0ee02499f336@nixpkgs.nixlore.dev>
References: <269434@nixpkgs.nixlore.dev> <269434.patch.0ee02499f336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269434#discussion_r1404798152
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mods/default.nix b/pkgs/tools/misc/mods/default.nix
> @@ -8,16 +8,16 @@
> [...]
> -    hash = "sha256-jOvXT/KAfSN9E4ZgntCbTu05VJu1jhGtv6gEgLStd98=";
> +    hash = "sha256-ZWH3YuN1cmdw96/HVzsp1u70ziUfupUeBjJiNI5a538=";
>    };
>  
> -  vendorHash = "sha256-GNGX8dyTtzRSUznEV/do1H7GEf6nYf0w+CLCZfkktfg=";
> +  vendorHash = "sha256-PgaxqfgtwBYnzyL2F/OPJP1rdmLOtBCTKEPhMgvC6XA=";
>  
>    ldflags = [ "-s" "-w" "-X=main.version=${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
```
