From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: remove version number from name
Date: Tue, 01 Oct 2024 19:56:25 +0000
Message-ID: <345754.rc1783450085@nixpkgs.nixlore.dev>
In-Reply-To: <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev> <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754#discussion_r1783450085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -122,7 +122,7 @@ let
>  in
>  buildFHSEnv {
>    inherit meta;
> -  name = "${pname}-${version}";
> +  name = "${pname}";

```suggestion
  name = pname;
```

``inherit meta`` should be last in the derivation.
