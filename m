From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Tue, 25 Jun 2024 13:55:29 +0000
Message-ID: <315025.rc1652871245@nixpkgs.nixlore.dev>
In-Reply-To: <315025.patch.d1dee481a509@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev> <315025.patch.d1dee481a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#discussion_r1652871245
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dssat/package.nix b/pkgs/by-name/ds/dssat/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  # https://github.com/DSSAT/dssat-csm-os/pull/417/
> +  charLimitPatch = fetchpatch {
> +    url = "https://github.com/DSSAT/dssat-csm-os/pull/417/commits/9215012a297c074f392b5e7eb90b8c20495f13f7.patch";
> +    hash = "sha256-WwJR5lnWtR3aYWZmk8pBC0/qaRqY0UrWHIaYp2ajImE=";
> +  };
> +in
> +stdenv.mkDerivation (final: {
> +  name = "dssat";

```suggestion
  pname = "dssat";
```

`name` is `pname` and `version` combined.
