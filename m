From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] omnom: 0-unstable-2024-11-20 -> 0.3.0
Date: Fri, 28 Mar 2025 07:19:47 +0000
Message-ID: <393904.rc2018048809@nixpkgs.nixlore.dev>
In-Reply-To: <393904.patch.4381ffcbb098@nixpkgs.nixlore.dev>
References: <393904@nixpkgs.nixlore.dev> <393904.patch.4381ffcbb098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393904#discussion_r2018048809
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
> @@ -11,13 +11,13 @@
> [...]
>      owner = "asciimoo";
>      repo = "omnom";
> -    rev = "dbf40c9c50b74335286faea7c5070bba11dced83";
> -    hash = "sha256-dl0jfFwn+Fd8/aQNhXFNEoDIMgMia2MHZntp0EKhimg=";
> +    tag = "v${version}";
> +    hash = "sha256-2D+hEOlyjCJQKnLBBO1cXeqTS/QUWraPWPtI8pCf9KM=";
>      fetchSubmodules = true;
>    };

Do we want to add an [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) now that the project uses stable releases?
