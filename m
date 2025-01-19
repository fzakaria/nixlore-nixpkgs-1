From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: 0-unstable-2024-02-24 -> 0-unstable-2024-11-11
Date: Sun, 19 Jan 2025 11:56:32 +0000
Message-ID: <374905.rc1921537108@nixpkgs.nixlore.dev>
In-Reply-To: <374905.patch.6641525d8b66@nixpkgs.nixlore.dev>
References: <374905@nixpkgs.nixlore.dev> <374905.patch.6641525d8b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374905#discussion_r1921537108
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -42,15 +45,19 @@ stdenv.mkDerivation {
> [...]
>          lib.makeBinPath [
>            bash
> +          unixtools.column
>            coreutils
>            gnugrep
>            gnused
>            jq
> +          lldap  # Needed for lldap_set_password

```suggestion
          lldap # Needed for lldap_set_password
```
