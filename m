From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.2.3
Date: Thu, 17 Apr 2025 10:46:45 +0000
Message-ID: <399386.rc2048699958@nixpkgs.nixlore.dev>
In-Reply-To: <399386.patch.1ed75eb022ca@nixpkgs.nixlore.dev>
References: <399386@nixpkgs.nixlore.dev> <399386.patch.1ed75eb022ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399386#discussion_r2048699958
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
> @@ -132,7 +132,7 @@ rustPlatform.buildRustPackage {
>    passthru.tests.version = testers.testVersion {
>      package = espanso;
>      # remove when updating to a release version
> -    version = "2.2.1";
> +    version = "2.2.3";

```suggestion
```
