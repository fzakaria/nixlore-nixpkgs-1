From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 12:57:12 +0000
Message-ID: <330897.rc1696918598@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696918598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndn-tools/package.nix b/pkgs/by-name/nd/ndn-tools/package.nix
> @@ -1,39 +1,39 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "ndn-tools";
> -  version = "22.12";
> +  version = "24.07";
>  
>    src = fetchFromGitHub {
>      owner = "named-data";
>      repo = pname;

```suggestion
    repo = "ndn-tools";
```
