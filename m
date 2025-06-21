From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 11:30:22 +0000
Message-ID: <413892.rc2160011938@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2133074413@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2133074413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160011938
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -39,6 +39,64 @@ let
>      #   { file = "module location"; value = <path/to/doc.xml>; }
>      merge = loc: defs: defs;
>    };
> +
> +  /**
> +    Custom type for `meta.tests` option.

A complete and accurate description of the input *and* output needs to be in the user facing documentation anyway, so I prefer to refer to that, rather than copy it to here.
