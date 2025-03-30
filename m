From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Sun, 30 Mar 2025 09:39:04 +0000
Message-ID: <394560.rc2020110158@nixpkgs.nixlore.dev>
In-Reply-To: <394560.r2727848520@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.r2727848520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2020110158
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decora_wifi/default.nix b/pkgs/development/python-modules/decora_wifi/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchPypi, python313Packages }:

You can take `requests` here directly, and it'll automatically come from the right Python version in the set. Also, extremely nitpicky style thing, but you might want to put every argument on a separate line, just to reduce diff sizes in the future.
