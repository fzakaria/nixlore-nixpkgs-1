From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dev-sidecar: init at 2.0.0
Date: Mon, 10 Mar 2025 15:43:19 +0000
Message-ID: <373006.rc1987560894@nixpkgs.nixlore.dev>
In-Reply-To: <373006.patch.a63537db36a1@nixpkgs.nixlore.dev>
References: <373006@nixpkgs.nixlore.dev> <373006.patch.a63537db36a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373006#discussion_r1987560894
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dev-sidecar/package.nix b/pkgs/by-name/de/dev-sidecar/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +let
> +  pname = "dev-sidecar";
> +  version = "1.8.9";
> +
> +  src = fetchurl {
> +    url = "https://github.com/docmirror/dev-sidecar/releases/download/v${version}/DevSidecar-${version}-node17.AppImage";

Have you tried a source build? See https://nixos.org/manual/nixpkgs/unstable/#javascript-buildNpmPackage
