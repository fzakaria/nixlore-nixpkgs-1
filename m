From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fum: init at 0.4.3
Date: Tue, 21 Jan 2025 15:49:09 +0000
Message-ID: <375329.rc1923970471@nixpkgs.nixlore.dev>
In-Reply-To: <375329.rc1923864484@nixpkgs.nixlore.dev>
References: <375329@nixpkgs.nixlore.dev> <375329.rc1923864484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375329#discussion_r1923970471
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fum/package.nix b/pkgs/by-name/fu/fum/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Fully ricable tui-based music client";
> +    homepage = "https://github.com/qxb3/fum";
> +    license = lib.licenses.mit;

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
