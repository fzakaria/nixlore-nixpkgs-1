From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mathemagix: init at 11126
Date: Wed, 24 Apr 2024 08:57:12 +0000
Message-ID: <305952.rc1577541250@nixpkgs.nixlore.dev>
In-Reply-To: <305952.rc1576469565@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev> <305952.rc1576469565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952#discussion_r1577541250
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchsvn {
> +    url = "https://subversion.renater.fr/anonscm/svn/mmx/";
> +    rev = 11126;
> +    hash = "sha256-AFnYd5oFg/wgaHPjfZmqXNljEpoFW4h6f3UG+KZauEs=";
> +  };
> +
> +  nativeBuildInputs = [

Fixed now, thanks!
