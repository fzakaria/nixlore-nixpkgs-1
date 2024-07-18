From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Thu, 18 Jul 2024 19:36:34 +0000
Message-ID: <328247.rc1683382716@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1683382716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -30,24 +30,19 @@ let
> [...]
> +    rev = "91f24d87e50cb748b121a6c24e65a01187699c22";
> +    hash = "sha256-L5KqiR+TgSyKjEBlkE0yOU1pemMHFk2PhEmxLdbbxUU=";
>    };
>  
>    patches =
>      [
> -      # fix overflow error
> -      (fetchpatch {

Please remove the unused fetchpatch from inputs.
