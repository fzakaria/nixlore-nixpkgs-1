From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/hocon: types refactoring
Date: Thu, 02 Oct 2025 06:23:32 +0000
Message-ID: <422474.rc2397191428@nixpkgs.nixlore.dev>
In-Reply-To: <422474.rc2394977931@nixpkgs.nixlore.dev>
References: <422474@nixpkgs.nixlore.dev> <422474.rc2394977931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422474#discussion_r2397191428
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
> @@ -97,36 +97,52 @@ in
>                optional = value.optional or false;
>                _type = "substitution";
>              };
> -      };
>  
> +        types = {

> There's seemingly no other formats exposing these sort of relevant types at the moment, so this PR will probably set the precedent.

Nevermind, it seems we already have `(pkgs.formats.systemd { }).lib.types`, I suppose it's better to just keep this pattern going then :)
