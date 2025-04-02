From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Wed, 02 Apr 2025 17:46:50 +0000
Message-ID: <394560.rc2025308000@nixpkgs.nixlore.dev>
In-Reply-To: <394560.rc2025178433@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.rc2025178433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2025308000
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "decora_wifi";
> +  version = "1.4";
> +  pyproject = true;
> +
> +  #No tag in github, so fetchPypi is OK to use.

You should maybe explain a bit or else the upstream maintainer might have trouble understanding why you need tags.
