From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: Init lib.mkDefinition
Date: Wed, 19 Mar 2025 21:33:51 +0000
Message-ID: <390983.rc2004339759@nixpkgs.nixlore.dev>
In-Reply-To: <390983.patch.33daa3f4b910@nixpkgs.nixlore.dev>
References: <390983@nixpkgs.nixlore.dev> <390983.patch.33daa3f4b910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390983#discussion_r2004339759
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1006,6 +1010,8 @@ let
>        map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
>      else if cfg._type or "" == "override" then
>        map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
> +    # else if cfg._type or "" == "definition" then
> +    #   map (mapAttrs (n: v: mkDefinition v)) (pushDownProperties cfg.content)

What's this for?
