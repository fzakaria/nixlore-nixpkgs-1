From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shottr: init at 1.8.1
Date: Fri, 31 Jan 2025 19:29:58 +0000
Message-ID: <375010.rc1937825952@nixpkgs.nixlore.dev>
In-Reply-To: <375010.patch.74dcbe1cee27@nixpkgs.nixlore.dev>
References: <375010@nixpkgs.nixlore.dev> <375010.patch.74dcbe1cee27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375010#discussion_r1937825952
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shottr/package.nix b/pkgs/by-name/sh/shottr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchurl {
> +    url = "https://shottr.cc/dl/Shottr-${finalAttrs.version}.dmg";
> +    hash = "sha256-I3LNLuhIRdjKDn79HWRK2B/tVsV+1aGt/aY442y3r2I=";
> +  };
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  sourceRoot = "Shottr.app";

```suggestion
  sourceRoot = ".";
```
