From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.1.1 -> 2.1.2
Date: Tue, 17 Oct 2023 11:08:25 +0000
Message-ID: <261263.rc1361932995@nixpkgs.nixlore.dev>
In-Reply-To: <261263.rc1360099718@nixpkgs.nixlore.dev>
References: <261263@nixpkgs.nixlore.dev> <261263.rc1360099718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261263#discussion_r1361932995
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -65,8 +71,10 @@ in buildGoModule rec {
>        updates to configuration when there is new code to deploy.
>      '';
>      homepage = "https://fluxcd.io";
> +    downloadPage = "https://github.com/fluxcd/flux2/releases/tag/v${version}";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ bryanasdev000 jlesquembre ];
> +    platforms = platforms.all;

Done!
