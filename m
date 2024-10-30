From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sly: init at 0.2.0
Date: Wed, 30 Oct 2024 09:48:31 +0000
Message-ID: <342227.rc1822241855@nixpkgs.nixlore.dev>
In-Reply-To: <342227.patch.b484aea079d2@nixpkgs.nixlore.dev>
References: <342227@nixpkgs.nixlore.dev> <342227.patch.b484aea079d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342227#discussion_r1822241855
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sly/package.nix b/pkgs/by-name/sl/sly/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  flutter324,
> +  fetchFromGitHub,
> +}:
> +
> +flutter324.buildFlutterApplication rec {
> +  pname = "sly";
> +  version = "0.2.0";

0.4 is released by now
