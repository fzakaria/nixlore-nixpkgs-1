From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Thu, 21 Dec 2023 01:37:13 +0000
Message-ID: <275684.rc1433346616@nixpkgs.nixlore.dev>
In-Reply-To: <275684.patch.fcdf228da007@nixpkgs.nixlore.dev>
References: <275684@nixpkgs.nixlore.dev> <275684.patch.fcdf228da007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275684#discussion_r1433346616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "distrobox";
> -  version = "1.5.0.2";
> +  version = "1.6.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "89luca89";
>      repo = finalAttrs.pname;

```suggestion
    repo = "distrobox";
```
This is wrong. If we append some suffix to distrobox, this would break the FOD.
