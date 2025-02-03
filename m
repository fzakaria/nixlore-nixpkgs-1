From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: 0.26.0 -> 0.27.0
Date: Mon, 03 Feb 2025 08:50:27 +0000
Message-ID: <377502.rc1938998005@nixpkgs.nixlore.dev>
In-Reply-To: <377502.patch.76cded50a1ad@nixpkgs.nixlore.dev>
References: <377502@nixpkgs.nixlore.dev> <377502.patch.76cded50a1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377502#discussion_r1938998005
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aichat/package.nix b/pkgs/by-name/ai/aichat/package.nix
> @@ -1,45 +1,53 @@
> [...]
> -, rustPlatform
> -, fetchFromGitHub
> -, pkg-config
> -, installShellFiles
> +{
> +  lib,
> +  stdenv,
> +  darwin,

```suggestion
```
