From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove myself from maintainer list of packages I don't use anymore
Date: Thu, 05 Sep 2024 21:44:25 +0000
Message-ID: <339910.rc1746191035@nixpkgs.nixlore.dev>
In-Reply-To: <339910.patch.3732e94603ad@nixpkgs.nixlore.dev>
References: <339910@nixpkgs.nixlore.dev> <339910.patch.3732e94603ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339910#discussion_r1746191035
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
> @@ -36,6 +36,5 @@ python3Packages.buildPythonApplication {
>      license = lib.licenses.gpl2Only;
>  
>      platforms = lib.platforms.gnu ++ lib.platforms.linux;
> -    maintainers = with lib.maintainers; [ kierdavis ];

The maintainers attribute should be kept when removing yourself from each list
