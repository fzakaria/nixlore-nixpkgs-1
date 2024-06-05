From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] home-assistant: 2024.5.5 -> 2024.6.0
Date: Wed, 05 Jun 2024 22:45:49 +0000
Message-ID: <317573.rc1628529073@nixpkgs.nixlore.dev>
In-Reply-To: <317573.patch.cf36eedc49af@nixpkgs.nixlore.dev>
References: <317573@nixpkgs.nixlore.dev> <317573.patch.cf36eedc49af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317573#discussion_r1628529073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/govee-local-api/default.nix b/pkgs/development/python-modules/govee-local-api/default.nix
> @@ -19,17 +19,9 @@ buildPythonPackage rec {
> [...]
>      repo = "govee-local-api";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-kmIuo/e3eLJTgmI+2Oq9Y0jov/133jXwgoBayGv33r4=";
> +    hash = "sha256-L9c/58B50E5Kk44j9tvtDZ0+ncJZ4KubTz/U9FI71+E=";
>    };
>  
> -  patches = [
> -    (fetchpatch2 {

Please remove the unused fetchpatch from inputs.
