From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sat, 06 Jul 2024 19:02:10 +0000
Message-ID: <324183.rc1667410232@nixpkgs.nixlore.dev>
In-Reply-To: <324183.rc1666939610@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.rc1666939610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1667410232
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://cdn.anidb.net/client/avdump3/avdump3_8293_stable.zip";
> +    hash = "sha256-H9Sn3I4S9CmymKIMHVagDy+7svHs285S3EJgYQo+ks0=";
> +    stripRoot = false;
> +  };
> +
> +  installPhase = ''

Oops, forgot to commit this change, sorry! Pushed now.
