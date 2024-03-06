From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olvid: init at 1.5.0
Date: Wed, 06 Mar 2024 18:56:44 +0000
Message-ID: <293350.rc1514996049@nixpkgs.nixlore.dev>
In-Reply-To: <293350.patch.bfd8cef28281@nixpkgs.nixlore.dev>
References: <293350@nixpkgs.nixlore.dev> <293350.patch.bfd8cef28281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293350#discussion_r1514996049
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ];
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "olvid";
> +  version = "1.5.0";
> +
> +  repo = "olvid";

`repo` is not a `mkDerivation` attr, therefore I would move it to `let...in`.
