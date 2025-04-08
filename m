From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: cosmic: init
Date: Tue, 08 Apr 2025 13:06:49 +0000
Message-ID: <396719.rc2033154575@nixpkgs.nixlore.dev>
In-Reply-To: <396719.rc2033146433@nixpkgs.nixlore.dev>
References: <396719@nixpkgs.nixlore.dev> <396719.rc2033146433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396719#discussion_r2033154575
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -216,6 +216,24 @@ with lib.maintainers;
>      enableFeatureFreezePing = true;
>    };
>  
> +  cosmic = {
> +    members = [
> +      a-kenji
> +      ahoneybun
> +      drakon64

@drakon64 please comment once you have accepted the NixOS org invitation and then @JohnRTitor can add you.
Blocking the PR until I hear about this.
