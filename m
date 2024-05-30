From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Thu, 30 May 2024 20:15:58 +0000
Message-ID: <277386.rc1621381386@nixpkgs.nixlore.dev>
In-Reply-To: <277386.r2089289593@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev> <277386.r2089289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#discussion_r1621381386
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravalib/default.nix b/pkgs/development/python-modules/stravalib/default.nix
> @@ -52,6 +54,5 @@ buildPythonPackage rec {
>      changelog = "https://github.com/stravalib/stravalib/releases/tag/v${version}";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ sikmir ];
> -    broken = lib.versionAtLeast pydantic.version "2";

stravalib still broken with pydantic v2
