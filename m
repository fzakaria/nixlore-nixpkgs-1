From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: fix macos build
Date: Tue, 14 Nov 2023 07:44:29 +0000
Message-ID: <267280.rc1392121375@nixpkgs.nixlore.dev>
In-Reply-To: <267280.patch.0dd2238ac7fb@nixpkgs.nixlore.dev>
References: <267280@nixpkgs.nixlore.dev> <267280.patch.0dd2238ac7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267280#discussion_r1392121375
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  sourceRoot = "${src.name}/mitmproxy-macos";
> +  pythonImportsCheck = [ "mitmproxy_macos" ];
> +  nativeBuildInputs = [
> +    hatchling
> +  ];
> +}

Would you please add `meta` to the package?
