From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Tue, 02 Apr 2024 14:59:17 +0000
Message-ID: <300343.rc1548064627@nixpkgs.nixlore.dev>
In-Reply-To: <300343.rc1545729149@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.rc1545729149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1548064627
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -228,8 +221,8 @@ beamPackages.mixRelease rec {
>    meta = with lib; {
>      description = "ActivityPub microblogging server";
>      homepage = "https://akkoma.social";
> -    license = licenses.agpl3Only;
> -    maintainers = with maintainers; [ mvs ];
> +    license = licenses.agpl3;

I agree.
