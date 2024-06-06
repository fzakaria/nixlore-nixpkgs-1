From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moodle-dl: 2.2.2.4 -> 2.3.7, add update script
Date: Thu, 06 Jun 2024 16:40:25 +0000
Message-ID: <307421.rc1629866010@nixpkgs.nixlore.dev>
In-Reply-To: <307421.rc1629623138@nixpkgs.nixlore.dev>
References: <307421@nixpkgs.nixlore.dev> <307421.rc1629623138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307421#discussion_r1629866010
X-GitHub-Login: jopejoe1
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

Yeah that works, I seamed to have head a wrong understanding of what a pyproject is and what not.
