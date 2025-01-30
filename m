From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diversion-cli: init at 0.7.195
Date: Thu, 30 Jan 2025 07:15:58 +0000
Message-ID: <372202.rc1935112363@nixpkgs.nixlore.dev>
In-Reply-To: <372202.rc1932868711@nixpkgs.nixlore.dev>
References: <372202@nixpkgs.nixlore.dev> <372202.rc1932868711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372202#discussion_r1935112363
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diversion-cli/package.nix b/pkgs/by-name/di/diversion-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchurl,
> +  lib,
> +  nix-update-script,
> +}:
> +let
> +  srcs = {
> +    "x86_64-linux" = {
> +      url = "https://dv-binaries.s3.us-east-2.amazonaws.com/linux_x86_64/dv";

Yes, usually you would use the [Wayback Machine](https://web.archive.org/)
