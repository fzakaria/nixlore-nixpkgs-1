From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpth: init at 3.4.3
Date: Thu, 05 Jun 2025 02:21:28 +0000
Message-ID: <414078.rc2127814602@nixpkgs.nixlore.dev>
In-Reply-To: <414078@nixpkgs.nixlore.dev>
References: <414078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414078#discussion_r2127814602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-photos-takeout-helper/package.nix b/pkgs/by-name/go/google-photos-takeout-helper/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  buildDartApplication,
> +  fetchFromGitHub,
> +}:
> +
> +buildDartApplication rec {
> +  pname = "google-photos-takeout-helper";

```suggestion
  pname = "gpth";
```
and change the attibute name.
This is the name other distros use: https://repology.org/project/gpth
