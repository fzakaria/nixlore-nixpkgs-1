From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ddnet: 18.9 -> 19.0
Date: Tue, 25 Feb 2025 14:50:53 +0000
Message-ID: <385026.rc1969942374@nixpkgs.nixlore.dev>
In-Reply-To: <385026.patch.8a031ae182bd@nixpkgs.nixlore.dev>
References: <385026@nixpkgs.nixlore.dev> <385026.patch.8a031ae182bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385026#discussion_r1969942374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
> @@ -32,13 +32,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "ddnet";
> -  version = "18.9";
> +  version = "19.0";
>  
>    src = fetchFromGitHub {
>      owner = "ddnet";
>      repo = pname;

```suggestion
    repo = "ddnet";
```
