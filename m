From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aba: init at 0.7.0
Date: Thu, 26 Oct 2023 02:54:53 +0000
Message-ID: <263457.rc1372517995@nixpkgs.nixlore.dev>
In-Reply-To: <263457.patch.82ee010f3e7a@nixpkgs.nixlore.dev>
References: <263457@nixpkgs.nixlore.dev> <263457.patch.82ee010f3e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263457#discussion_r1372517995
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    just
> +    scdoc
> +  ];
> +
> +  # There are no tests
> +  doCheck = false;

Unless the build support function crashes as a result, I believe the default way to handle this is to just leave it on.
