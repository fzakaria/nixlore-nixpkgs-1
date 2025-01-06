From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Mon, 06 Jan 2025 12:50:11 +0000
Message-ID: <357145.rc1904114398@nixpkgs.nixlore.dev>
In-Reply-To: <357145.patch.60b69732ddc7@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev> <357145.patch.60b69732ddc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145#discussion_r1904114398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  automake,
> +}:
> +stdenv.mkDerivation {
> +  pname = "hfsutils";
> +  version = "3.2.6";
> +
> +  src = fetchTarball {
> +    url = "https://ftp.osuosl.org/pub/clfs/conglomeration/hfsutils/hfsutils-3.2.6.tar.gz";

```suggestion
    url = "https://ftp.osuosl.org/pub/clfs/conglomeration/hfsutils/hfsutils-${version}.tar.gz";
```
