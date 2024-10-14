From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create the stdenv team
Date: Mon, 14 Oct 2024 03:15:14 +0000
Message-ID: <347959.rc1798708289@nixpkgs.nixlore.dev>
In-Reply-To: <347959.rc1797339871@nixpkgs.nixlore.dev>
References: <347959@nixpkgs.nixlore.dev> <347959.rc1797339871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347959#discussion_r1798708289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -950,6 +950,15 @@ with lib.maintainers;
> [...]
>    };
>  
> +  stdenv = {
> +    # TODO: https://github.com/NixOS/nixpkgs/issues/347955
> +    members = [ ];
> +    scope = "Maintain the standard environment and its surrounding logic.";
> +    shortName = "stdenv";
> +    enableFeatureFreezePing = true;

There can conceivably be release blockers relating to problems with the standard environment, so it seems fine to me.
