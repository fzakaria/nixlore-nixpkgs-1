From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.49.2 -> 15.54.3
Date: Fri, 21 Jun 2024 08:10:03 +0000
Message-ID: <321463.rc1648584474@nixpkgs.nixlore.dev>
In-Reply-To: <321463.patch.c5dbc8fb48e3@nixpkgs.nixlore.dev>
References: <321463@nixpkgs.nixlore.dev> <321463.patch.c5dbc8fb48e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321463#discussion_r1648584474
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -38,11 +35,11 @@ mkDerivation rec {
> [...]
>            url = "${base_url}/teamviewer_${version}_amd64.deb";
> -          sha256 = "sha256-Ag41RQD4lp4Sxuz6wZwiFzVxUalV+M3Zwa2Cug4iNSM=";
> +          sha256 = "sha256-41zVX2svomcRKu2ow1A/EeKojBIpABO4o2EZxappzgo=";
>         };
>         aarch64-linux = fetchurl {
>            url = "${base_url}/teamviewer_${version}_arm64.deb";
> -          sha256 = "sha256-JGSmFq4q8TQJVIrS6qQxIxZPNKgor+pFetextLJPHtg=";
> +          sha256 = "sha256-wuQYWeYgXW54/5dpiGzJxZ9JZDlUgFgCKq8Z4xV2HlI=";

```suggestion
          hash = "sha256-wuQYWeYgXW54/5dpiGzJxZ9JZDlUgFgCKq8Z4xV2HlI=";
```
