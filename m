From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intiface-central: 2.6.4 -> 2.6.5
Date: Fri, 07 Feb 2025 03:05:25 +0000
Message-ID: <379435.rc1945895033@nixpkgs.nixlore.dev>
In-Reply-To: <379435.patch.b17b1f67c1a0@nixpkgs.nixlore.dev>
References: <379435@nixpkgs.nixlore.dev> <379435.patch.b17b1f67c1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379435#discussion_r1945895033
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intiface-central/package.nix b/pkgs/by-name/in/intiface-central/package.nix
> @@ -29,8 +32,9 @@ flutterPackages.stable.buildFlutterApplication rec {
>      name = "${pname}-${version}-cargo-deps";
>      inherit src;
>      sourceRoot = "${src.name}/intiface-engine-flutter-bridge";
> -    hash = "sha256-1j1maTrR7V/Tlu7uimTJuoEtxhn5Hn0VmR0GnJuKIoo=";
> +    hash = "sha256-2Sk0Ww9lawWke3xRToghed7SaJTeCDEQlXUy989oiTA=";

This has seems to be incorrect
```suggestion
    hash = "sha256-z9i0xT0e8G9spOmXpI2yFee/y3ZEh69YqL+7zRWszzA=";
   ```
