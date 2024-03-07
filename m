From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Thu, 07 Mar 2024 22:34:48 +0000
Message-ID: <277443.rc1516927548@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.2d82fc0fd14d@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.2d82fc0fd14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1516927548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgzero/default.nix b/pkgs/development/python-modules/pgzero/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "pgzero";
> +    rev = version;
> +    sha256 = "sha256-O3fQCs8lwyF42N2vmlJvkk/UqsNS3T4geDiHZj9lS3M=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

Why do we need wheel? I don't think it is actually required
