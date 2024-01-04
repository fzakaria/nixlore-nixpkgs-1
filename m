From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Thu, 04 Jan 2024 19:50:39 +0000
Message-ID: <276112.rc1442185951@nixpkgs.nixlore.dev>
In-Reply-To: <276112.rc1442120573@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.rc1442120573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1442185951
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26695,20 +26692,6 @@ with pkgs;
>  
>    mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
>  
> -  # Backwards compatibility.
> -  mod_dnssd = apacheHttpdPackages.mod_dnssd;

I'm working on a fix
