From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Tue, 31 Dec 2024 14:12:29 +0000
Message-ID: <369574.rc1900131704@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1900131704
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-ui.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-ui.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://dec05eba.com/snapshot/${pname}.git.${version}.tar.gz";
> +    hash = "sha256-2gB6FWys5RGDlwc1OZ0NnjU8eIGJefpjc94YKJSnyPI=";
> +  };
> +
> +  sourceRoot = ".";

No need for this
