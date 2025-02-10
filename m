From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softflowd: init at 1.1.1
Date: Mon, 10 Feb 2025 08:31:24 +0000
Message-ID: <379809.rc1948586928@nixpkgs.nixlore.dev>
In-Reply-To: <379809.rc1948270382@nixpkgs.nixlore.dev>
References: <379809@nixpkgs.nixlore.dev> <379809.rc1948270382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379809#discussion_r1948586928
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softflowd/package.nix b/pkgs/by-name/so/softflowd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  buildInputs = [
> +    libpcap
> +  ];
> +
> +  meta = with lib; {

Good to know
