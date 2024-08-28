From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: update vulnerability description
Date: Wed, 28 Aug 2024 20:28:50 +0000
Message-ID: <338006.rc1735253177@nixpkgs.nixlore.dev>
In-Reply-To: <338006.patch.537d3c4b5a34@nixpkgs.nixlore.dev>
References: <338006@nixpkgs.nixlore.dev> <338006.patch.537d3c4b5a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338006#discussion_r1735253177
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -70,6 +80,11 @@ stdenv.mkDerivation rec {
>          project lead:
>          <https://matrix.org/blog/2024/08/16/this-week-in-matrix-2024-08-16/#dept-of-encryption-closed-lock-with-key>
> 
> +      * A blog post about libolm's deprecation on the Matrix.org blog that also
> +        explains why upstream believes the vulnerabilities are not exploitable
> +        over the network:
> +        <https://matrix.org/blog/2024/08/libolm-deprecation/>

I would remove the TWIM link (since it is included in this) and make this just:
```suggestion
      * The statement about the deprecation and vulnerabilities from the
        Matrix.org Foundation:
        <https://matrix.org/blog/2024/08/libolm-deprecation/>
```
as the earlier paragraph will already give the context of upstream’s view on the matter.
