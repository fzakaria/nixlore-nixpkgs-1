From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/darkhttpd: change listening address default to ::1
Date: Mon, 25 Nov 2024 14:17:41 +0000
Message-ID: <353402.rc1856694709@nixpkgs.nixlore.dev>
In-Reply-To: <353402.rc1849099829@nixpkgs.nixlore.dev>
References: <353402@nixpkgs.nixlore.dev> <353402.rc1849099829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353402#discussion_r1856694709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -27,11 +27,11 @@ in {
>      };
>  
>      address = mkOption {
> -      default = "127.0.0.1";
> +      default = "::1";

🤔 probably, I am unsure
