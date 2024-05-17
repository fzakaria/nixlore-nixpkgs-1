From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: unstable-2023-11-17 -> 4.0.0-unstable-2024-05-17
Date: Fri, 17 May 2024 14:35:19 +0000
Message-ID: <312296.rc1605115636@nixpkgs.nixlore.dev>
In-Reply-To: <312296.rc1605041902@nixpkgs.nixlore.dev>
References: <312296@nixpkgs.nixlore.dev> <312296.rc1605041902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312296#discussion_r1605115636
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-symbols/default.nix b/pkgs/data/fonts/material-symbols/default.nix
> @@ -1,18 +1,19 @@
> [...]
> +  rename,
> +  unstableGitUpdater,
>  }:
> -
>  stdenvNoCC.mkDerivation {
>    pname = "material-symbols";
> -  version = "unstable-2023-11-17";
> +  version = "unstable-2024-05-16";

~There are both updated. Am I missing something?~ 

Sorry didn't realize

EDIT: Done!
