From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.env-canada: 0.10.2 -> 0.11.2
Date: Wed, 11 Jun 2025 18:26:09 +0000
Message-ID: <415647.rc2140819073@nixpkgs.nixlore.dev>
In-Reply-To: <415647.patch.764de98987b4@nixpkgs.nixlore.dev>
References: <415647@nixpkgs.nixlore.dev> <415647.patch.764de98987b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415647#discussion_r2140819073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/env-canada/default.nix b/pkgs/development/python-modules/env-canada/default.nix
> @@ -20,15 +20,15 @@
> [...]
>    disabled = pythonOlder "3.11";
>  
>    src = fetchFromGitHub {
>      owner = "michaeldavie";
>      repo = "env_canada";
> -    tag = version;
> +    tag = "v${version}";
>      hash = "sha256-OguS5oRo7wNQUvT33k6+Sg8GE4GipFo84F/13TADUpw=";

No hash change :shrug:
