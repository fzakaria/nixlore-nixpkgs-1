From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: 15 -> 16 for 24.11+
Date: Fri, 02 Aug 2024 07:09:19 +0000
Message-ID: <329611.rc1701393693@nixpkgs.nixlore.dev>
In-Reply-To: <329611.rc1697467876@nixpkgs.nixlore.dev>
References: <329611@nixpkgs.nixlore.dev> <329611.rc1697467876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329611#discussion_r1701393693
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25942,20 +25942,20 @@ with pkgs;
>      postgresql_15_jit
>      postgresql_16_jit
>    ;
> -  postgresql = postgresql_15;
> -  postgresql_jit = postgresql_15_jit;
> +  postgresql = postgresql_16;
> +  postgresql_jit = postgresql_16_jit;

Sounds good, I'd suggest we do the policy change on the next postgresql release (which will include a v17 iirc).
Then, it's explicit because the default server version is not the default package anymore.
