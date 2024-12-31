From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.12 -> 6.3.6
Date: Tue, 31 Dec 2024 07:46:13 +0000
Message-ID: <345904.rc1899965695@nixpkgs.nixlore.dev>
In-Reply-To: <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
References: <345904@nixpkgs.nixlore.dev> <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345904#discussion_r1899965695
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -18,12 +18,12 @@
> [...]
> -    version = "c21-s10"; # see NEED_COLUMNAR_API/NEED_SECONDARY_API in Manticore's cmake/GetColumnar.cmake
> +    version = "c25-s15-k3"; # see NEED_COLUMNAR_API/NEED_SECONDARY_API/NEED_KNN_API in Manticore's cmake/GetColumnar.cmake
>      src = fetchFromGitHub {
>        owner = "manticoresoftware";
>        repo = "columnar";
>        rev = finalAttrs.version;
> -      hash = "sha256-TGFGFfoyHnPSr2U/9dpqFLUN3Dt2jDQrTF/xxDY4pdE=";
> +      hash = "sha256-WD84JVmHrXJkAre7fgsnWkGA84WSuw6Pa2EXyE/k4zA=";

```suggestion
      hash = "sha256-im7bjf7h+if/H+Gpq7SnSURKWtTJQRnCpATebTBKKy0=";
```
as reported by ofborg
