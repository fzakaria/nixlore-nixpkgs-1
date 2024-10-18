From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clouddrive2: init at 0.7.21
Date: Fri, 18 Oct 2024 14:30:54 +0000
Message-ID: <349204.rc1806606771@nixpkgs.nixlore.dev>
In-Reply-To: <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
References: <349204@nixpkgs.nixlore.dev> <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349204#discussion_r1806606771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clouddrive2/package.nix b/pkgs/by-name/cl/clouddrive2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "clouddrive2";
> +  version = "0.7.21";
> +
> +  src = fetchurl {
> +    url = "https://github.com/cloud-fs/cloud-fs.github.io/releases/download/v${version}/clouddrive-2-${os}-${arch}-${version}.tgz";
> +    sha256 =

```suggestion
    hash =
```
