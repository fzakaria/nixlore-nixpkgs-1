From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion-bootstrapper: init at 0.0.7
Date: Wed, 27 Mar 2024 19:40:48 +0000
Message-ID: <299479.rc1541926286@nixpkgs.nixlore.dev>
In-Reply-To: <299479.patch.1e7a8ff63535@nixpkgs.nixlore.dev>
References: <299479@nixpkgs.nixlore.dev> <299479.patch.1e7a8ff63535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299479#discussion_r1541926286
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion-bootstrapper/package.nix b/pkgs/by-name/sc/scion-bootstrapper/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "bootstrapper";
> +    rev = "v${version}";
> +    hash = "sha256-X4lNgd6klIw0NW9NVG+d1JK+WNfOclbu43GYucelB7o=";
> +  };
> +
> +  vendorHash = "sha256-X4bOIvNlyQoAWOd3L6suE64KnlCV6kuE1ieVecVYWOw=";
> +
> +  doCheck = false;

I would suggest we keep this `false` until upstream figures out what to do about the checks:

- https://github.com/netsec-ethz/bootstrapper/pull/18
- https://github.com/netsec-ethz/bootstrapper/issues/19
