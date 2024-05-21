From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Tue, 21 May 2024 19:26:08 +0000
Message-ID: <304721.rc1608853420@nixpkgs.nixlore.dev>
In-Reply-To: <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1608853420
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace $out/bin/lldap-cli --replace "column" "${util-linux}/bin/column"
> +    substituteInPlace $out/bin/lldap-cli --replace "lldap_set_password" "${lldap}/bin/lldap_set_password"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "LLDAP-CLI is a command line interface for LLDAP.";

```suggestion
    description = "Command line interface for LLDAP";
```
