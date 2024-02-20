From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.18.3 -> 0.19.0
Date: Tue, 20 Feb 2024 22:18:58 +0000
Message-ID: <290190.rc1496606667@nixpkgs.nixlore.dev>
In-Reply-To: <290190.patch.f6c0c1141974@nixpkgs.nixlore.dev>
References: <290190@nixpkgs.nixlore.dev> <290190.patch.f6c0c1141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290190#discussion_r1496606667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16871,6 +16871,7 @@ with pkgs;
>    cargo-apk = callPackage ../development/tools/rust/cargo-apk { };
>    cargo-audit = callPackage ../development/tools/rust/cargo-audit {
>      inherit (darwin.apple_sdk.frameworks) Security;
> +    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;

```suggestion
    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
```
