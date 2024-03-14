From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-security-too: 5.3.3 -> 5.4.2
Date: Thu, 14 Mar 2024 19:00:26 +0000
Message-ID: <292973.rc1525363507@nixpkgs.nixlore.dev>
In-Reply-To: <292973.patch.dd3329327d9f@nixpkgs.nixlore.dev>
References: <292973@nixpkgs.nixlore.dev> <292973.patch.dd3329327d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292973#discussion_r1525363507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -82,6 +71,7 @@ buildPythonPackage rec {
>      passlib
>      importlib-resources
>      wtforms
> +    freezegun

This is declared wrong, it is only used in tests
