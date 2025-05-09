From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Fri, 09 May 2025 20:04:23 +0000
Message-ID: <397233.rc2082425704@nixpkgs.nixlore.dev>
In-Reply-To: <397233.rc2082399342@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev> <397233.rc2082399342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#discussion_r2082425704
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit src;
> +    name = "${pname}-${version}";
> +    hash = "sha256-t952WH6zq7POVvdX3fI7kXXfPiaAXjfsvoqI/aq5Fn0=";
> +  };
> +
> +  buildAndTestSubdir = "vl-convert-python";
> +
> +  RUSTY_V8_ARCHIVE = librusty_v8;

Thanks!
