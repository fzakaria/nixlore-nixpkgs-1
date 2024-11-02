From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sat, 02 Nov 2024 19:26:43 +0000
Message-ID: <353086.rc1826711947@nixpkgs.nixlore.dev>
In-Reply-To: <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1826711947
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
> @@ -6,16 +6,17 @@
> [...]
>    };
>  
>    nativeBuildInputs = with python3.pkgs; [
> -    setuptools-scm
> +    pdm-backend
>    ];
>  
>    propagatedBuildInputs = with python3.pkgs; [

we should be able to drop setuptools here, now that the package uses pdm-backend
