From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: fix timeline options type
Date: Wed, 03 Jul 2024 10:23:07 +0000
Message-ID: <324083.rc1663959282@nixpkgs.nixlore.dev>
In-Reply-To: <324083.rc1663943064@nixpkgs.nixlore.dev>
References: <324083@nixpkgs.nixlore.dev> <324083.rc1663943064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324083#discussion_r1663959282
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -353,4 +353,6 @@ in
>        ) (attrNames cfg.configs);
>      }
>    );
> +
> +  meta.maintainers = [ maintainers.Djabx ];

> The `with lib;` at top of NixOS module is bad practice considering it leads to `nested with` which can cause issues in static analysis, and lead to ambiguity and some edge cases. In general, it is good practice to avoid it.

I'm not really sure to understand the point here, but I believe you :)

Is there any good resources / tutorial on how to write nix files ? And maybe some trap to avoid ?
