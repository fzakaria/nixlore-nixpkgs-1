From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: use finalAttrs pattern and versionCheckHook
Date: Tue, 08 Jul 2025 01:52:08 +0000
Message-ID: <423259.rc2191316365@nixpkgs.nixlore.dev>
In-Reply-To: <423259.patch.b87fa77b80b4@nixpkgs.nixlore.dev>
References: <423259@nixpkgs.nixlore.dev> <423259.patch.b87fa77b80b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423259#discussion_r2191316365
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxedo-rs/package.nix b/pkgs/by-name/tu/tuxedo-rs/package.nix
> @@ -26,8 +26,8 @@ rustPlatform.buildRustPackage rec {
>  
>    passthru.tests.version = testers.testVersion {
>      package = tuxedo-rs;

```suggestion
    package = finalAttrs.finalPackage;
```
