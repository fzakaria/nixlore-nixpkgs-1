From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create the stdenv team
Date: Sat, 12 Oct 2024 00:17:33 +0000
Message-ID: <347959.rc1797505860@nixpkgs.nixlore.dev>
In-Reply-To: <347959.rc1797339048@nixpkgs.nixlore.dev>
References: <347959@nixpkgs.nixlore.dev> <347959.rc1797339048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347959#discussion_r1797505860
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -950,6 +950,15 @@ with lib.maintainers;
>      shortName = "Serokell employees";
>    };
>  
> +  stdenv = {
> +    # TODO: https://github.com/NixOS/nixpkgs/issues/347955
> +    members = [ ];

Getting @emilazy & yourself (@philiptaron) right now along with @reckenrode. Awaiting a response from @Ericson2314 but I am pretty sure he'll want to be on it.
