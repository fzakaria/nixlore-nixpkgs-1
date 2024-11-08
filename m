From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywikibot: init at 9.5.0
Date: Fri, 08 Nov 2024 07:11:11 +0000
Message-ID: <333068.rc1833812237@nixpkgs.nixlore.dev>
In-Reply-To: <333068.rc1813469960@nixpkgs.nixlore.dev>
References: <333068@nixpkgs.nixlore.dev> <333068.rc1813469960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333068#discussion_r1833812237
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywikibot/default.nix b/pkgs/development/python-modules/pywikibot/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  requests,
> +  packaging,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pywikibot";
> +  version = "9.3.1";

Updated to latest release, which is now 9.5.0.
