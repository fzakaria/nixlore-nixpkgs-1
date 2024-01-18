From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchecker: init at 0.1.2
Date: Thu, 18 Jan 2024 11:39:05 +0000
Message-ID: <281401.rc1457320682@nixpkgs.nixlore.dev>
In-Reply-To: <281401.rc1456508827@nixpkgs.nixlore.dev>
References: <281401@nixpkgs.nixlore.dev> <281401.rc1456508827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281401#discussion_r1457320682
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uchecker/package.nix b/pkgs/by-name/uc/uchecker/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [
> +    "uchecker"
> +  ];
> +
> +  meta = with lib; {

The package uses the source which would be `fromSource`. 

> A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.

from https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance
