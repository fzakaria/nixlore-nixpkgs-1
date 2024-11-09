From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symcc: init at 1.0-unstable-2024-07-16
Date: Sat, 09 Nov 2024 10:12:31 +0000
Message-ID: <351654.rc1835333463@nixpkgs.nixlore.dev>
In-Reply-To: <351654.rc1835332840@nixpkgs.nixlore.dev>
References: <351654@nixpkgs.nixlore.dev> <351654.rc1835332840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351654#discussion_r1835333463
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symcc/package.nix b/pkgs/by-name/sy/symcc/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    llvm_17
> +    z3
> +  ];
> +
> +  meta = {

Thanks. Fixed.
