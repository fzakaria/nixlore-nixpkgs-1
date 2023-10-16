From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octorpki: init at 1.5.10
Date: Mon, 16 Oct 2023 12:59:22 +0000
Message-ID: <261385.rc1360629876@nixpkgs.nixlore.dev>
In-Reply-To: <261385.rc1360568608@nixpkgs.nixlore.dev>
References: <261385@nixpkgs.nixlore.dev> <261385.rc1360568608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261385#discussion_r1360629876
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octorpki/package.nix b/pkgs/by-name/oc/octorpki/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-X main.talpath=${placeholder "out"}/"
> +  ];
> +
> +  subPackages = [
> +    "cmd/octorpki"
> +  ];
> +
> +  # arin.tal is special and need to be downloaded manually after agreeing to the terms.

This comment is obsolete, anyways. Removed.
