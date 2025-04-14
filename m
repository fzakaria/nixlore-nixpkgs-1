From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-root-data: add missing homepage
Date: Mon, 14 Apr 2025 11:55:44 +0000
Message-ID: <396613.rc2041990237@nixpkgs.nixlore.dev>
In-Reply-To: <396613.patch.3d7333403c48@nixpkgs.nixlore.dev>
References: <396613@nixpkgs.nixlore.dev> <396613.patch.3d7333403c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396613#discussion_r2041990237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dns-root-data/package.nix b/pkgs/by-name/dn/dns-root-data/package.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = with lib; {
> +    homepage = "https://data.iana.org/root-anchors/";

https://root-servers.org/ links to https://www.iana.org/domains/root/files which I think is more fitting here 

```suggestion
    homepage = "https://www.iana.org/domains/root/files";
```
