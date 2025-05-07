From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] holo-daemon: init at 0.7.0, holo-cli: init at 0.5.0
Date: Wed, 07 May 2025 16:20:24 +0000
Message-ID: <402789.rc2078021326@nixpkgs.nixlore.dev>
In-Reply-To: <402789.patch.b242ada52054@nixpkgs.nixlore.dev>
References: <402789@nixpkgs.nixlore.dev> <402789.patch.b242ada52054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402789#discussion_r2078021326
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildInputs = [
> +    pcre2
> +  ];
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +

We should remove this as well
