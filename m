From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.oauth{,2}: drop
Date: Fri, 16 May 2025 22:25:53 +0000
Message-ID: <407672.rc2093738728@nixpkgs.nixlore.dev>
In-Reply-To: <407672.rc2093705978@nixpkgs.nixlore.dev>
References: <407672@nixpkgs.nixlore.dev> <407672.rc2093705978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407672#discussion_r2093738728
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10167,8 +10167,6 @@ self: super: with self; {
>  
>    oath = callPackage ../development/python-modules/oath { };
>  
> -  oauth = callPackage ../development/python-modules/oauth { };
> -
>    oauth2 = callPackage ../development/python-modules/oauth2 { };

So, should I do something?
Should I maybe add a recommendation in the `throw` message to "use any of the many alternatives"
