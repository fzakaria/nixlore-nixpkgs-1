From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autotrash: move to pkgs/by-name and include manpage
Date: Mon, 23 Sep 2024 15:24:44 +0000
Message-ID: <343855.rc1771669305@nixpkgs.nixlore.dev>
In-Reply-To: <343855.rc1771525404@nixpkgs.nixlore.dev>
References: <343855@nixpkgs.nixlore.dev> <343855.rc1771525404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343855#discussion_r1771669305
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1035,8 +1035,6 @@ self: super: with self; {
>  
>    autoslot = callPackage ../development/python-modules/autoslot { };
>  
> -  autotrash = callPackage ../development/python-modules/autotrash { };

Good idea, thanks!
