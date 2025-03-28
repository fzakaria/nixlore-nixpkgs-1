From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanhub-import: 1.0.7 -> 1.2.0
Date: Fri, 28 Mar 2025 05:44:26 +0000
Message-ID: <388138.rc2017964881@nixpkgs.nixlore.dev>
In-Reply-To: <388138.rc2011028436@nixpkgs.nixlore.dev>
References: <388138@nixpkgs.nixlore.dev> <388138.rc2011028436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388138#discussion_r2017964881
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beanhub-import/package.nix b/pkgs/by-name/be/beanhub-import/package.nix
> @@ -1,36 +1,28 @@
> [...]
> -  pydantic,
> -  pytz,
> -  pyyaml,
> +  python3,
>  }:
>  
> -buildPythonPackage rec {
> +python3.pkgs.buildPythonPackage rec {

okay, I revert it back to the old format. only update version and use hatching instead of poetry.
