From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanhub-import: 1.0.7 -> 1.2.0
Date: Mon, 24 Mar 2025 23:23:12 +0000
Message-ID: <388138.rc2011052602@nixpkgs.nixlore.dev>
In-Reply-To: <388138.rc2011028436@nixpkgs.nixlore.dev>
References: <388138@nixpkgs.nixlore.dev> <388138.rc2011028436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388138#discussion_r2011052602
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

I thought `buildPythonPackage` and `python3.pkgs.buildPythonPackage` are the same thing? Are they different?

And as this is a library, isn't the `buildPythonApplication` one for application, like command line tools?
