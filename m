From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Thu, 10 Oct 2024 21:41:32 +0000
Message-ID: <320396.rc1796130310@nixpkgs.nixlore.dev>
In-Reply-To: <320396.rc1643448090@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.rc1643448090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1796130310
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29698,6 +29698,10 @@ with pkgs;
>  
>    cutecapture = callPackage ../applications/video/cutecapture { };
>  
> +  cwtch-ui = callPackage ../by-name/cw/cwtch-ui/package.nix {
> +    flutter = flutter313;

As I predicted, cwtch 1.15.0, released this week, updates to support the latest flutter, so this entry in `all-packages.nix` has been removed.
