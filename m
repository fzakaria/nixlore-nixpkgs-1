From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libgit2: 1.8.4 -> 1.9.0 (also pygit2 update)
Date: Tue, 21 Jan 2025 22:10:29 +0000
Message-ID: <373096.rc1924427151@nixpkgs.nixlore.dev>
In-Reply-To: <373096.patch.396775bc8df7@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev> <373096.patch.396775bc8df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096#discussion_r1924427151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygit2/default.nix b/pkgs/development/python-modules/pygit2/default.nix
> @@ -17,29 +17,16 @@
> [...]
>      inherit pname version;
> -    hash = "sha256-eymmeWuqFfyJ1EOsjVF3VBHZseWwbcQNRYxWyFdrSKI=";
> +    hash = "sha256-+ivAULLC0+c7VNbVQceSF4Vho0TwfkCfUy1buXrHuJQ=";
>    };
>  
> -  patches = [
> -    # fix for GCC 14
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
