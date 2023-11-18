From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sat, 18 Nov 2023 23:16:48 +0000
Message-ID: <265771.rc1398284920@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1398252435@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1398252435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1398284920
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,190 @@
> [...]
> +  frontend = stdenv.mkDerivation {
> +    pname = "dorion-ui";
> +    inherit version src;
> +
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = "${src}/yarn.lock";
> +      hash = "sha256-tEIaEQqnnrbJMMPICVAdU0EQ6AxhLJ3xhGczUQoG1W0=";
> +    };

@lilyinstarlight, i'm pinging you to put this fix on your radar.
