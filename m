From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] approxmc: init at 4.1.23
Date: Thu, 28 Dec 2023 22:38:43 +0000
Message-ID: <277278.rc1437907857@nixpkgs.nixlore.dev>
In-Reply-To: <277278.patch.02f58ae811c0@nixpkgs.nixlore.dev>
References: <277278@nixpkgs.nixlore.dev> <277278.patch.02f58ae811c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277278#discussion_r1437907857
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arjun-cnf/package.nix b/pkgs/by-name/ar/arjun-cnf/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # Can be removed after next release
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/meelgroup/arjun/commit/34188760f1ab4b1b557c45ccaee8d2b9b6f0b901.patch";
> +      hash = "sha256-E/yk2ohHP2BAFg353r8EU01bZCqeEjvpJCrBsxPiOWM=";
> +    })
> +    # Based on https://github.com/meelgroup/arjun/commit/99c4ed4ad820674632c5d9bbcc98c001f8cac98f

whats is the motivation for not using that patch as is ?
