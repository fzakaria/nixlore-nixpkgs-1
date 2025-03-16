From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rundir: init at 1.0.0
Date: Sun, 16 Mar 2025 22:13:15 +0000
Message-ID: <390489.rc1997747055@nixpkgs.nixlore.dev>
In-Reply-To: <390489.patch.0e356a824b9c@nixpkgs.nixlore.dev>
References: <390489@nixpkgs.nixlore.dev> <390489.patch.0e356a824b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390489#discussion_r1997747055
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_rundir/package.nix b/pkgs/by-name/pa/pam_rundir/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "pam_rundir";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://jjacky.com/pam_rundir/pam_rundir-${version}.tar.gz";
> +    sha256 = "sha256-x3m2me0jd3o726h7f2ftOV/pV/PJYTj67kX4eie8wCA=";

```suggestion
    hash = "sha256-x3m2me0jd3o726h7f2ftOV/pV/PJYTj67kX4eie8wCA=";
```
