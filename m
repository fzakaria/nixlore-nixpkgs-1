From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] josm: 19017 -> 19039
Date: Thu, 11 Apr 2024 14:14:14 +0000
Message-ID: <303329.rc1561098647@nixpkgs.nixlore.dev>
In-Reply-To: <303329.patch.48122e807c4b@nixpkgs.nixlore.dev>
References: <303329@nixpkgs.nixlore.dev> <303329.patch.48122e807c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303329#discussion_r1561098647
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
> @@ -3,20 +3,20 @@
> [...]
>    srcs = {
>      jar = fetchurl {
>        url = "https://josm.openstreetmap.de/download/josm-snapshot-${version}.jar";
> -      hash = "sha256-+PSsvauVe+e+qB7sz9AFmC/dZhWHFHe0zWYPEhgvRIQ=";
> +      hash = "sha256-iH6g18lJrvfAvtkAaVPSK7vhgdU6oI7X10GkFcwpsBs=";
>      };
>      macosx = fetchurl {
>        url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java17.zip";

```suggestion
      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java21.zip";
```
