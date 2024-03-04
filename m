From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldap-auth-sh: init at unstable-2019-02-23
Date: Mon, 04 Mar 2024 23:56:40 +0000
Message-ID: <293008.rc1511954387@nixpkgs.nixlore.dev>
In-Reply-To: <293008.patch.01f523d7d3fd@nixpkgs.nixlore.dev>
References: <293008@nixpkgs.nixlore.dev> <293008.patch.01f523d7d3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293008#discussion_r1511954387
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldap-auth-sh/package.nix b/pkgs/by-name/ld/ldap-auth-sh/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +, coreutils
> +, gnused
> +, gnugrep
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "ldap-auth-sh";
> +  version = "unstable-2019-02-23";

```suggestion
  version = "0-unstable-2019-02-23";
```

versions must start with a digit
