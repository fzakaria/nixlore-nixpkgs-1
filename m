From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogen: init at 1.4.1
Date: Thu, 12 Sep 2024 08:16:45 +0000
Message-ID: <335762.rc1756369734@nixpkgs.nixlore.dev>
In-Reply-To: <335762.rc1752055903@nixpkgs.nixlore.dev>
References: <335762@nixpkgs.nixlore.dev> <335762.rc1752055903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335762#discussion_r1756369734
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-aVUCGAVIRv0DFpoIGXyRYBZyQ2URnA0slv9WoKtYK1w=";
> +  };
> +
> +  vendorHash = "sha256-vT67stjOwMwfcYZGcvsk+P0VcunKPaBp8tgZDYufgto=";
> +
> +  patches = [ ./ogen.patch ];
> +
> +  doCheck = false;

removed.
