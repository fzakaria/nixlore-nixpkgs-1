From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Sun, 10 Dec 2023 23:37:27 +0000
Message-ID: <261158.rc1421840299@nixpkgs.nixlore.dev>
In-Reply-To: <261158@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1421840299
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40867,6 +40867,8 @@ with pkgs;
>  
>    parsedmarc = with python3Packages; toPythonApplication parsedmarc;
>  
> +  passmark-performancetest = callPackage ../tools/misc/passmark-performancetest { };

Or use the new `pkgs/by-name` hierarchy?
