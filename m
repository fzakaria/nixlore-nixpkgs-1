From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wibo: 0.4.2 -> 0.6.14
Date: Thu, 24 Oct 2024 06:17:54 +0000
Message-ID: <291723.rc1814329941@nixpkgs.nixlore.dev>
In-Reply-To: <291723.patch.bbdf7817f839@nixpkgs.nixlore.dev>
References: <291723@nixpkgs.nixlore.dev> <291723.patch.bbdf7817f839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291723#discussion_r1814329941
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "wibo";
> -  version = "0.4.2";
> +  version = "0.6.12";

```suggestion
  version = "0.6.16";
```
Latest version by now
