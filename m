From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck-sarif: init at 0.4.2
Date: Wed, 08 May 2024 20:45:18 +0000
Message-ID: <266575.rc1594613139@nixpkgs.nixlore.dev>
In-Reply-To: <266575.rc1390419645@nixpkgs.nixlore.dev>
References: <266575@nixpkgs.nixlore.dev> <266575.rc1390419645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266575#discussion_r1594613139
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellcheck-sarif/package.nix b/pkgs/by-name/sh/shellcheck-sarif/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "psastras";
> +    repo = "sarif-rs";
> +    rev = "${pname}-v${version}";
> +    hash = "sha256-EzWzDeIeSJ11CVcVyAhMjYQJcKHnieRrFkULc5eXAno=";
> +  };
> +
> +  cargoSha256 = "sha256-JuE/Z0qrS/3BRlb0jTGDfV0TYk74Q75X1wv/IERxqeQ=";

sorry this took so long. thanks though! :)
