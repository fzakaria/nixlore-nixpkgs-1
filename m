From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxidized: fix ssh support
Date: Mon, 08 Sep 2025 13:12:19 +0000
Message-ID: <425381.rc2330209005@nixpkgs.nixlore.dev>
In-Reply-To: <425381.rc2330207842@nixpkgs.nixlore.dev>
References: <425381@nixpkgs.nixlore.dev> <425381.rc2330207842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425381#discussion_r2330209005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxidized/package.nix b/pkgs/by-name/ox/oxidized/package.nix
> @@ -17,17 +27,58 @@ bundlerApp {
>      "oxs"
>    ];
>  
> +  gemConfig = {
> +    rugged = attrs: {

Also I just noticed that you are not merging the defaultGemConfig which is a likely a source of some duplication.
