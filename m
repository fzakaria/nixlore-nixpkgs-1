From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] highscore: init at 0-unstable-2026-01-01
Date: Fri, 02 Jan 2026 17:55:43 +0000
Message-ID: <368431.rc2658149891@nixpkgs.nixlore.dev>
In-Reply-To: <368431.patch.ed9cb017b2ce@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev> <368431.patch.ed9cb017b2ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431#discussion_r2658149891
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highscore-prosystem/package.nix b/pkgs/by-name/hi/highscore-prosystem/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "highscore-prosystem";
> +  version = "0-unstable-2025-12-27";
> +
> +  src = fetchFromGitLab {
> +    owner = "alice-m";

```suggestion
    owner = "highscore-emu";
```
