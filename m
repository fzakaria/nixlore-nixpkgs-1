From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ranger: 1.9.3 -> 1.9.3-unstable-2023-08-23
Date: Mon, 22 Apr 2024 12:38:23 +0000
Message-ID: <280143.rc1574685396@nixpkgs.nixlore.dev>
In-Reply-To: <280143.rc1550223514@nixpkgs.nixlore.dev>
References: <280143@nixpkgs.nixlore.dev> <280143.rc1550223514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280143#discussion_r1574685396
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/ranger/default.nix b/pkgs/applications/file-managers/ranger/default.nix
> @@ -1,28 +1,30 @@
> [...]
>  , improvedEncodingDetection ? true
>  , rightToLeftTextSupport ? false
>  }:
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "ranger";
> -  version = "1.9.3";
> +  version = "unstable-2023-08-23";

@9ary, can you incorporate this suggestion? (Add `Co-authored-by:` if you don't commit it via the GitHub UI.)
