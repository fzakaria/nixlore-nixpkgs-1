From: "criyle" <criyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-judge: init at 1.8.0
Date: Sat, 11 Nov 2023 02:45:31 +0000
Message-ID: <266576.rc1390097706@nixpkgs.nixlore.dev>
In-Reply-To: <266576.rc1389731351@nixpkgs.nixlore.dev>
References: <266576@nixpkgs.nixlore.dev> <266576.rc1389731351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266576#discussion_r1390097706
X-GitHub-Login: criyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26404,6 +26404,8 @@ with pkgs;
>  
>    go-cqhttp = callPackage ../servers/go-cqhttp { };
>  
> +  go-judge = callPackage ../servers/go-judge { };
> +

Thanks, moved to `pkgs/by-name`
