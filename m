From: "apgrucza" <apgrucza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonar-scanner-cli-minimal: init at 7.1.0.4889
Date: Sun, 01 Jun 2025 23:34:41 +0000
Message-ID: <409394.rc2119726041@nixpkgs.nixlore.dev>
In-Reply-To: <409394.rc2115070916@nixpkgs.nixlore.dev>
References: <409394@nixpkgs.nixlore.dev> <409394.rc2115070916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409394#discussion_r2119726041
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1164,6 +1164,24 @@ with pkgs;
>      jdk = jdk8;
>    };
>  
> +  sonar-scanner-cli-minimal = (

Parentheses removed. This should be ready to merge now @SuperSandro2000.
