From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(bats): bats-libs add pre/postinstall hook and use finalAttrs, update bats-file to 0.4.0 and add bats-detik
Date: Sun, 05 Nov 2023 16:19:36 +0000
Message-ID: <265652.rc1382604369@nixpkgs.nixlore.dev>
In-Reply-To: <265652.patch.8c747e39cc16@nixpkgs.nixlore.dev>
References: <265652@nixpkgs.nixlore.dev> <265652.patch.8c747e39cc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265652#discussion_r1382604369
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
> @@ -47,6 +47,29 @@
> [...]
> +      mkdir -p "$out/share/bats/bats-detik"
> +      cp -r lib/* "$out/share/bats/bats-detik"
> +    '';
> +    meta = {
> +      description = "A library to ease e2e tests of applications in K8s environments";
> +      platforms = lib.platforms.all;
> +      homepage = "https://github.com/bats-core/bats-detik";
> +      license = lib.licenses.cc0;

```suggestion
      license = lib.licenses.mit;
```
https://github.com/bats-core/bats-detik/blob/master/LICENSE
