From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildbot: add maintainer team, react plugins
Date: Sat, 30 Dec 2023 09:04:55 +0000
Message-ID: <277466.rc1438521346@nixpkgs.nixlore.dev>
In-Reply-To: <277466.patch.df7497170de1@nixpkgs.nixlore.dev>
References: <277466@nixpkgs.nixlore.dev> <277466.patch.df7497170de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277466#discussion_r1438521346
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildbot/master.nix b/pkgs/development/tools/continuous-integration/buildbot/master.nix
> @@ -156,7 +156,7 @@ let
>        description = "An open-source continuous integration framework for automating software build, test, and release processes";
>        homepage = "https://buildbot.net/";
>        changelog = "https://github.com/buildbot/buildbot/releases/tag/v${version}";
> -      maintainers = with maintainers; [ ryansydnor lopsided98 ];

Dropping `ryansydnor`, they were added as a maintainer when buildbot was first added to nixpkgs but don't seem to have ever been active in nixpkgs.
