From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pythreejs: init at 2.4.1
Date: Tue, 29 Apr 2025 12:14:56 +0000
Message-ID: <402804.rc2066194542@nixpkgs.nixlore.dev>
In-Reply-To: <402804.rc2066187271@nixpkgs.nixlore.dev>
References: <402804@nixpkgs.nixlore.dev> <402804.rc2066187271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402804#discussion_r2066194542
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythreejs/default.nix b/pkgs/development/python-modules/pythreejs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-C6UGOnYxLEX2XDds5F9a8zGZSEtM56WeeRrYxNdGqGc=";
> +  };
> +
> +  patches = [
> +    # make regex python 3.11 compatible
> +    ./fix-re.error.patch
> +  ];

The change is a bit annoying to escape, and a patch is a bit more robust.
