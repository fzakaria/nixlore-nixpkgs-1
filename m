From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxidized: fix ssh support
Date: Tue, 09 Sep 2025 11:39:26 +0000
Message-ID: <425381.rc2333190921@nixpkgs.nixlore.dev>
In-Reply-To: <425381.rc2330207842@nixpkgs.nixlore.dev>
References: <425381@nixpkgs.nixlore.dev> <425381.rc2330207842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425381#discussion_r2333190921
X-GitHub-Login: stepbrobd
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

thanks a lot! i should've been more careful.

i've opened #441440 to address this
