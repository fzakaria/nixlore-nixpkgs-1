From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Mon, 30 Oct 2023 12:31:32 +0000
Message-ID: <264331.rc1376133899@nixpkgs.nixlore.dev>
In-Reply-To: <264331.rc1376043086@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.rc1376043086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1376133899
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,325 @@
> [...]
> +        type = with types; listOf str;
> +        description = ''
> +          Extra flags to pass to the substitute server.
> +        '';
> +        default = [];
> +        example = lib.literalExpression ''
> +          [ "--compression=zstd:6" "--repl" "--discover=no" ]
> +        '';

Got it.
