From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 06 Jun 2025 08:19:14 +0000
Message-ID: <414394.rc2131741890@nixpkgs.nixlore.dev>
In-Reply-To: <414394.patch.82d7ca065caf@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.patch.82d7ca065caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2131741890
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
> @@ -153,6 +153,7 @@ stdenv.mkDerivation rec {
>  
>    passthru.tests = {
>      uefiCdrom = nixosTests.boot.uefiCdrom;
> +    refind = nixosTests.refind;

```suggestion
    inherit (nixosTests) refind;
```
