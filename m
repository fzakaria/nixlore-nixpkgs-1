From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbigkit: add Archlinux patches, build shared object, set broken on Darwin
Date: Wed, 02 Oct 2024 12:13:03 +0000
Message-ID: <345659.rc1784398185@nixpkgs.nixlore.dev>
In-Reply-To: <345659.rc1784392845@nixpkgs.nixlore.dev>
References: <345659@nixpkgs.nixlore.dev> <345659.rc1784392845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345659#discussion_r1784398185
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jbigkit/default.nix b/pkgs/development/libraries/jbigkit/default.nix
> @@ -1,17 +1,55 @@
> [...]
>    pname = "jbigkit";
>    version = "2.1";
>  
>    src = fetchurl {
> -    url = "https://www.cl.cam.ac.uk/~mgk25/jbigkit/download/${pname}-${version}.tar.gz";
> -    sha256 = "0cnrcdr1dwp7h7m0a56qw09bv08krb37mpf7cml5sjdgpyv0cwfy";
> +    url = "https://www.cl.cam.ac.uk/~mgk25/jbigkit/download/jbigkit-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-3nEGtr+vSV1oZcfdesbKE4G9EuDYFAXqgefyFnJj2TI=";

```
$ nix hash to-sri --type sha256 0cnrcdr1dwp7h7m0a56qw09bv08krb37mpf7cml5sjdgpyv0cwfy
sha256-3nEGtr+vSV1oZcfdesbKE4G9EuDYFAXqgefyFnJj2TI=
```
