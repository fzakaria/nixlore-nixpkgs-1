From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Wed, 14 May 2025 22:40:50 +0000
Message-ID: <405753.rc2089863279@nixpkgs.nixlore.dev>
In-Reply-To: <405753.rc2089027609@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.rc2089027609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2089863279
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-FVUCcqKTq6qdNkYHTYFiUxt2HIaNC5LK0BEUfz8Mue8=";
> +  };
> +
> +  docfile = fetchurl {
> +    url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/${stdenv.hostPlatform.uname.system}-Docs.py";
> +    hash = "${dochash}";
> +  };

What shoud `meta.sourceProvenance` be set to in this case? `binaryBytecode`?
