From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-absorb: 0.6.10 -> 0.6.11
Date: Fri, 01 Dec 2023 01:27:01 +0000
Message-ID: <270789.rc1411495558@nixpkgs.nixlore.dev>
In-Reply-To: <270789.rc1408854475@nixpkgs.nixlore.dev>
References: <270789@nixpkgs.nixlore.dev> <270789.rc1408854475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270789#discussion_r1411495558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-absorb/default.nix b/pkgs/applications/version-management/git-absorb/default.nix
> @@ -2,20 +2,20 @@
> [...]
>    pname = "git-absorb";
> -  version = "0.6.10";
> +  version = "0.6.11";
>  
>    src = fetchFromGitHub {
>      owner = "tummychow";
> -    repo = pname;
> +    repo = "git-absorb";

true, but using $pname in many places where they are not meant to be used and strings just match by coincidence is also not nice.
