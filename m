From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.astro-build.astro-vscode: 2.3.3 -> 2.8.3
Date: Thu, 21 Mar 2024 18:55:25 +0000
Message-ID: <285139.rc1534483962@nixpkgs.nixlore.dev>
In-Reply-To: <285139.patch.b3c465849172@nixpkgs.nixlore.dev>
References: <285139@nixpkgs.nixlore.dev> <285139.patch.b3c465849172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285139#discussion_r1534483962
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -342,8 +342,8 @@ let
>          mktplcRef = {
>            name = "astro-vscode";
>            publisher = "astro-build";
> -          version = "2.3.3";
> -          sha256 = "sha256-A7+7lnCPAtSWUfHLNKbYqKuTxi2Nx05Qdh5HCkT1dnM=";
> +          version = "2.7.5";

```suggestion
          version = "2.8.3";
```
