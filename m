From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Sun, 16 Mar 2025 04:47:58 +0000
Message-ID: <379891.rc1997481332@nixpkgs.nixlore.dev>
In-Reply-To: <379891.patch.8579b43123c3@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev> <379891.patch.8579b43123c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#discussion_r1997481332
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    repo = "julec-ir";
> +    rev = "a274782922e4275c4a036d63acffd3369dbc382f";
> +    name = "jule-ir-${finalAttrs.version}";
> +    hash = "sha256-TXMSXTGTzZntPUhT6QTmn3nD2k855ZoAW9aQWyhrE8s=";
> +  };
> +
> +  dontConfigure = true;
> +  propagatedBuildInputs = [ clang ];

Why does clang need to be propagated?
