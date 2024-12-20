From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] golem: 1.0.27 -> 1.1.0
Date: Fri, 20 Dec 2024 07:15:47 +0000
Message-ID: <364767.rc1893559290@nixpkgs.nixlore.dev>
In-Reply-To: <364767.patch.41f7c189aa39@nixpkgs.nixlore.dev>
References: <364767@nixpkgs.nixlore.dev> <364767.patch.41f7c189aa39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364767#discussion_r1893559290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -81,6 +81,7 @@ rustPlatform.buildRustPackage rec {
>      changelog = "https://github.com/golemcloud/golem/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/golemcloud/golem/releases/tag/${tag.src}";
```
While we are there.
