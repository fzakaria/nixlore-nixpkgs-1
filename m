From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moodle-dl: 2.2.2.4 -> 2.3.7, add update script
Date: Fri, 07 Jun 2024 00:08:18 +0000
Message-ID: <307421.rc1630429413@nixpkgs.nixlore.dev>
In-Reply-To: <307421.rc1629623138@nixpkgs.nixlore.dev>
References: <307421@nixpkgs.nixlore.dev> <307421.rc1629623138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307421#discussion_r1630429413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmpppy/default.nix b/pkgs/development/python-modules/xmpppy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, gitUpdater
> +, six
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "xmpppy";
> +  version = "0.7.1";
> +  format = "setuptools";

Since it is the go to format going forward, we made it simpler to set and easier to find old usages.
