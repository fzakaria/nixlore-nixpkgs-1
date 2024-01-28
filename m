From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-testing: 7.0-2024-01-07 -> 7.0-2024-01-27
Date: Sun, 28 Jan 2024 07:59:02 +0000
Message-ID: <280182.rc1468781955@nixpkgs.nixlore.dev>
In-Reply-To: <280182.rc1468765333@nixpkgs.nixlore.dev>
References: <280182@nixpkgs.nixlore.dev> <280182.rc1468765333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280182#discussion_r1468781955
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
> @@ -25,14 +25,14 @@
> [...]
> +        sha256 =		"0wvk3wx5lm2jvyip6b96ja464hdzp9klb7b7ng5i3mdldabh0jba";
>        };
>      };
>      libVersion = {
> -      version =			"7.0-2024-01-07";
> +      version =			"7.0-2024-01-27";
>        libSources = {
>          symbols.rev =		"eedf6c9ddac2816023e817d4dc91032f9d7390b9";

for `kicad-testing` (the latest commit on the stable branch)
it is recommended to use the latest stable tag on the libraries' repos
(as these repos don't have a corresponding stable branch)

these tags are indeed updated infrequently (around once a month)
though i update `libVersion.version` to reflect it is actually considered up-to-date
