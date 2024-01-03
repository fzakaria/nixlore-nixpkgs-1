From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoci: Add version literal and shell completions
Date: Wed, 03 Jan 2024 08:10:35 +0000
Message-ID: <263801.rc1440169723@nixpkgs.nixlore.dev>
In-Reply-To: <263801.rc1438949220@nixpkgs.nixlore.dev>
References: <263801@nixpkgs.nixlore.dev> <263801.rc1438949220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263801#discussion_r1440169723
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoci/default.nix b/pkgs/tools/misc/diffoci/default.nix
> @@ -16,12 +19,30 @@ buildGoModule rec {
> [...]
> +        --zsh <(${diffoci}/bin/${pname} completion zsh)
> +    '';
> 
>    meta = with lib; {
>      description = "Diff for Docker and OCI container images";
>      homepage = "https://github.com/reproducible-containers/diffoci/";
>      license = licenses.asl20;
> +    mainProgram = pname;

Done, no worries :smile:
