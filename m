From: "danihek" <danihek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Thu, 12 Dec 2024 21:08:50 +0000
Message-ID: <364360.rc1882888092@nixpkgs.nixlore.dev>
In-Reply-To: <364360.rc1882853131@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.rc1882853131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1882888092
X-GitHub-Login: danihek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hellwal/package.nix b/pkgs/by-name/he/hellwal/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    longDescription = ''
> +      Pywal-like color palette generator, but faster and in C.
> +    '';
> +    license = lib.licenses.mit;
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];

``platforms.all`` - [hellwal: init at 1.0.2](https://github.com/danihek/nixpkgs/commit/705757de399aca7b773e95651e2974224bfcb8f5)
