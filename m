From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Tue, 10 Jun 2025 19:50:54 +0000
Message-ID: <370468.rc2138660364@nixpkgs.nixlore.dev>
In-Reply-To: <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev> <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#discussion_r2138660364
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nodejs,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +buildNpmPackage rec {
> +  pname = "sillytavern";
> +  version = "1.13.0";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```

sometimes a little whitespace/new line goes a long way in terms of readability.
