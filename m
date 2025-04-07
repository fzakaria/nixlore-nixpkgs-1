From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwin2rack: 2.13.0 -> 2.13.0-unstable-2025-04-07
Date: Mon, 07 Apr 2025 10:24:19 +0000
Message-ID: <396598.rc2030944197@nixpkgs.nixlore.dev>
In-Reply-To: <396598.patch.9b844c04dc78@nixpkgs.nixlore.dev>
References: <396598@nixpkgs.nixlore.dev> <396598.patch.9b844c04dc78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396598#discussion_r2030944197
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
> @@ -53,7 +53,7 @@ let
>  
>    vcvRackSdk = srcOnly vcv-rack;
>    pname = "airwin2rack";
> -  version = "2.13.0";
> +  version = "0-unstable-2025-04-07";

```suggestion
  version = "2.13.0-unstable-2025-04-07";
```
This should be the last release version, since the package had a proper release.
