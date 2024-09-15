From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.4.1 -> 9.5.0
Date: Sun, 15 Sep 2024 16:49:31 +0000
Message-ID: <342101.rc1760133337@nixpkgs.nixlore.dev>
In-Reply-To: <342101.patch.803d2e92b2e0@nixpkgs.nixlore.dev>
References: <342101@nixpkgs.nixlore.dev> <342101.patch.803d2e92b2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342101#discussion_r1760133337
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -16,13 +16,13 @@
> [...]
>      owner = "OSGeo";
>      repo = "PROJ";
>      rev = finalAttrs.version;
> -    hash = "sha256-sLlG9NNHST9d0G5hV1tOGpTSv4rbUxERW3kwGC+t1iU=";
> +    hash = "sha256-j7Bvv8F9wxrcQlquRa7Pdj5HTUJhwo8Wc1/JbULkUhM=";
>    };
>  
>    patches = [

already fixed in libcurl?
