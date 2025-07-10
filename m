From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optolith: init at 1.5.2
Date: Thu, 10 Jul 2025 01:15:20 +0000
Message-ID: <423788.rc2196295375@nixpkgs.nixlore.dev>
In-Reply-To: <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
References: <423788@nixpkgs.nixlore.dev> <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423788#discussion_r2196295375
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optolith/package.nix b/pkgs/by-name/op/optolith/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "optolith";
> +  version = "1.5.2";
> +
> +  src = requireFile rec {
> +    name = "989002-Optolith_1.5.2.tar.gz";
> +    sha256 = "0n7lg4x2yg4a3mxa4bv5bchanm21418ffiw74m2pdwk2zjq8908a";

```suggestion
    hash = "0n7lg4x2yg4a3mxa4bv5bchanm21418ffiw74m2pdwk2zjq8908a";
```
