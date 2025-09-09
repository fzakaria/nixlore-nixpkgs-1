From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxidized: fix ssh support
Date: Tue, 09 Sep 2025 12:26:17 +0000
Message-ID: <425381.rc2333363797@nixpkgs.nixlore.dev>
In-Reply-To: <425381.rc2330207842@nixpkgs.nixlore.dev>
References: <425381@nixpkgs.nixlore.dev> <425381.rc2330207842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425381#discussion_r2333363797
X-GitHub-Login: liberodark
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

Hi,

Good to know.

Best Regards
