From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Firefox: 128.0.3 -> 129.0; Firefox-128-ESR: 128.0esr -> 128.1.0esr; Firefox-115-ESR: 115.13.0esr -> 115.14.0esr
Date: Tue, 06 Aug 2024 11:09:15 +0000
Message-ID: <332608.rc1705347722@nixpkgs.nixlore.dev>
In-Reply-To: <332608.rc1704943673@nixpkgs.nixlore.dev>
References: <332608@nixpkgs.nixlore.dev> <332608.rc1704943673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332608#discussion_r1705347722
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -96,14 +96,14 @@
>  
>    firefox-esr-128 = buildMozillaMach rec {
>      pname = "firefox";
> -    version = "128.0esr";
> +    version = "128.1.0esr";

Well no need to block because of me
