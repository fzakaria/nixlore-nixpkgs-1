From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Mon, 14 Oct 2024 11:37:25 +0000
Message-ID: <348370.rc1799330983@nixpkgs.nixlore.dev>
In-Reply-To: <348370@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1799330983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20140,6 +20140,7 @@ with pkgs;
>  
>    heimdal = callPackage ../development/libraries/kerberos/heimdal.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
> +    inherit (darwin) libresolv;

```suggestion
```
