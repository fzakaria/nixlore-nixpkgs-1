From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.astropy: Disable another flakey test
Date: Wed, 03 Apr 2024 21:02:28 +0000
Message-ID: <301311.rc1550495375@nixpkgs.nixlore.dev>
In-Reply-To: <301311.patch.6e3e787e0fa1@nixpkgs.nixlore.dev>
References: <301311@nixpkgs.nixlore.dev> <301311.patch.6e3e787e0fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301311#discussion_r1550495375
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -79,9 +79,9 @@ buildPythonPackage rec {
>  
>      # flaky
>      "test_timedelta_conversion"
> -    # More flaky tests, see: https://github.com/NixOS/nixpkgs/issues/294392

why not leave this comment ooc?
