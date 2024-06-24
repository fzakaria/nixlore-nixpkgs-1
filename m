From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: init at 2.2.1
Date: Mon, 24 Jun 2024 01:42:44 +0000
Message-ID: <321523.rc1650247370@nixpkgs.nixlore.dev>
In-Reply-To: <321523.patch.61b9cbba76da@nixpkgs.nixlore.dev>
References: <321523@nixpkgs.nixlore.dev> <321523.patch.61b9cbba76da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321523#discussion_r1650247370
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Cogmasters";
> +    repo = "concord";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-8k/W6007U1/s3vx03i1929a5RKZtpW/jOr4JDwmzwp8=";
> +  };
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}"];

nit: tiny formatting difference when I run `nixfmt` locally. Otherwise looks great!

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
