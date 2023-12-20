From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Wed, 20 Dec 2023 21:01:09 +0000
Message-ID: <272092.rc1433179979@nixpkgs.nixlore.dev>
In-Reply-To: <272092.patch.0cdcc5febbfd@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.patch.0cdcc5febbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1433179979
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkclipblock/package.nix b/pkgs/by-name/gt/gtkclipblock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "gtkclipblock";
> +  version = "0.2.2";
> +
> +  src = source;

```suggestion
  inherit pname version src;
```
