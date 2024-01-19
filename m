From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dublin-traceroute: 0.4.2-unstable-2023-04-12 -> 0.4.2-unstable-2024-01-09
Date: Fri, 19 Jan 2024 16:06:04 +0000
Message-ID: <281978.rc1459259852@nixpkgs.nixlore.dev>
In-Reply-To: <281978.patch.805064fd44f9@nixpkgs.nixlore.dev>
References: <281978@nixpkgs.nixlore.dev> <281978.patch.805064fd44f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281978#discussion_r1459259852
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dublin-traceroute/package.nix b/pkgs/by-name/du/dublin-traceroute/package.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "dublin-traceroute";
> -  version = "0.4.2-unstable-2023-04-12";
> +  version = "unstable-2024-01-09";

```suggestion
  version = "0.4.2-unstable-2024-01-09";
```
