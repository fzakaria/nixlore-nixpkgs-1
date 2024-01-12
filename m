From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polylux2pdfpc: init at 0.3.1
Date: Fri, 12 Jan 2024 15:48:40 +0000
Message-ID: <280525.rc1450628168@nixpkgs.nixlore.dev>
In-Reply-To: <280525@nixpkgs.nixlore.dev>
References: <280525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280525#discussion_r1450628168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34689,6 +34689,8 @@ with pkgs;
>  
>    polylith = callPackage ../development/tools/misc/polylith { };
>  
> +  polylux2pdfpc = callPackage ../tools/typesetting/polylux2pdfpc { };

Please use [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md).
