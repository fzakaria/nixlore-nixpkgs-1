From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitimasu: init at 0-unstable-2023-10-24
Date: Thu, 21 Nov 2024 21:59:17 +0000
Message-ID: <357618.rc1852964682@nixpkgs.nixlore.dev>
In-Reply-To: <357618.patch.4b05e36cf3c3@nixpkgs.nixlore.dev>
References: <357618@nixpkgs.nixlore.dev> <357618.patch.4b05e36cf3c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357618#discussion_r1852964682
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitimasu/package.nix b/pkgs/by-name/mi/mitimasu/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "mitimasu";
> +  version = "2023-10-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "kemomimi-no-sato";
> +    repo = "mitimasu-webfont";
> +    rev = "6798f7a192d5c60adf75a3d32184057b8579e3c5";
> +    sha256 = "sha256-yiAnIVZY9DoIborO/s2KSlt6Zq1kAjKewLd30qBQqio=";

```suggestion
    hash = "sha256-yiAnIVZY9DoIborO/s2KSlt6Zq1kAjKewLd30qBQqio=";
```
