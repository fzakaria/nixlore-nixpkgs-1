From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnom: 0-unstable-2024-11-20 -> 0.3.0
Date: Fri, 28 Mar 2025 14:25:59 +0000
Message-ID: <394006.rc2018784518@nixpkgs.nixlore.dev>
In-Reply-To: <394006.rc2018779678@nixpkgs.nixlore.dev>
References: <394006@nixpkgs.nixlore.dev> <394006.rc2018779678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394006#discussion_r2018784518
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
> @@ -2,27 +2,37 @@
> [...]
> -    rev = "dbf40c9c50b74335286faea7c5070bba11dced83";
> -    hash = "sha256-dl0jfFwn+Fd8/aQNhXFNEoDIMgMia2MHZntp0EKhimg=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-2D+hEOlyjCJQKnLBBO1cXeqTS/QUWraPWPtI8pCf9KM=";
>      fetchSubmodules = true;
>    };
>  
>    vendorHash = "sha256-dsS5w8JXIwkneWScOFzLSDiXq+clgK+RdYiMw0+FnvY=";

Changed. It should change, I suppose. It's a different version
or you mean the vendor hash?
