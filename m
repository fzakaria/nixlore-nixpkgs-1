From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: init at 9.1.0
Date: Tue, 29 Apr 2025 14:57:29 +0000
Message-ID: <402831.rc2066761594@nixpkgs.nixlore.dev>
In-Reply-To: <402831.patch.da898c72cd82@nixpkgs.nixlore.dev>
References: <402831@nixpkgs.nixlore.dev> <402831.patch.da898c72cd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402831#discussion_r2066761594
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-linguist/package.nix b/pkgs/by-name/gi/github-linguist/package.nix
> @@ -0,0 +1,62 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  buildRubyGem,
> +  bundlerEnv,
> +  ruby,
> +  openssl,

```suggestion
```
