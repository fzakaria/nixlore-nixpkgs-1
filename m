From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nose2pytest: init at 1.0.12
Date: Wed, 31 Jul 2024 21:30:02 +0000
Message-ID: <330725.rc1699127646@nixpkgs.nixlore.dev>
In-Reply-To: <330725@nixpkgs.nixlore.dev>
References: <330725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330725#discussion_r1699127646
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1933,6 +1933,8 @@ with pkgs;
>      postgresql = postgresql_14;
>    };
>  
> +  nose2pytest = with python3Packages; toPythonApplication nose2pytest;

Shouldn't we use `pkgs/by-name` for this?
