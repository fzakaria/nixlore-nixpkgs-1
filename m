From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nosql-booster: 8.1.9 -> 10.0.0
Date: Tue, 15 Apr 2025 10:18:06 +0000
Message-ID: <398820.rc2044189369@nixpkgs.nixlore.dev>
In-Reply-To: <398820.r2767710894@nixpkgs.nixlore.dev>
References: <398820@nixpkgs.nixlore.dev> <398820.r2767710894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398820#discussion_r2044189369
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nosql-booster/package.nix b/pkgs/by-name/no/nosql-booster/package.nix
> @@ -6,15 +6,15 @@
> [...]
>    pname = "nosql-booster";
> -  version = "8.1.9";
> +  version = "10.0.0";
>    src = fetchurl {
> -    url = "https://s3.nosqlbooster.com/download/releasesv8/nosqlbooster4mongo-${version}.AppImage";
> -    sha256 = "sha256-ZJdCHOodJel7Apb//s96vrf1Ruml/NLUMQ9eFFR9tfU=";
> +    url = "https://s3.nosqlbooster.com/download/releasesv${lib.versions.major version}/nosqlbooster4mongo-${version}.AppImage";
> +    sha256 = "sha256-HjQgcg7tG8J7bizvEy32N3/e6ybBQO0XISUdCuGi6SM=";

```suggestion
    hash = "sha256-HjQgcg7tG8J7bizvEy32N3/e6ybBQO0XISUdCuGi6SM=";
```
