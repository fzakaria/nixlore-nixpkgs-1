From: "Huy-Ngo" <Huy-Ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwidgets: init at v0.1.1
Date: Fri, 15 Dec 2023 07:20:45 +0000
Message-ID: <273552.rc1427635856@nixpkgs.nixlore.dev>
In-Reply-To: <273552.rc1427415831@nixpkgs.nixlore.dev>
References: <273552@nixpkgs.nixlore.dev> <273552.rc1427415831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273552#discussion_r1427635856
X-GitHub-Login: Huy-Ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwidgets/default.nix b/pkgs/development/python-modules/urwidgets/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, urwid
> +, wheel
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "urwidgets";
> +  version = "0.1.1";
> +  pyproject = true;

Updated
