From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: cosmic: init
Date: Tue, 08 Apr 2025 13:02:16 +0000
Message-ID: <396719.rc2033146433@nixpkgs.nixlore.dev>
In-Reply-To: <396719.patch.bd73db9d0a32@nixpkgs.nixlore.dev>
References: <396719@nixpkgs.nixlore.dev> <396719.patch.bd73db9d0a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396719#discussion_r2033146433
X-GitHub-Login: JohnRTitor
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

Addition of drakon64 is still pending as they aren't in the NixOS org yet.
