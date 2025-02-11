From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: fix package
Date: Tue, 11 Feb 2025 14:57:47 +0000
Message-ID: <381121.rc1951012071@nixpkgs.nixlore.dev>
In-Reply-To: <381121.patch.542644d79bf3@nixpkgs.nixlore.dev>
References: <381121@nixpkgs.nixlore.dev> <381121.patch.542644d79bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381121#discussion_r1951012071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -19,13 +19,15 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "stalwart-mail";
> -  version = "0.11.6";
> +  version = "0.11.6-unstable";

```suggestion
  version = "0.11.6-unstable-2025-02-04";
```
