From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Sat, 18 May 2024 10:47:32 +0000
Message-ID: <311759.rc1605756610@nixpkgs.nixlore.dev>
In-Reply-To: <311759.patch.7c63311f4525@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.patch.7c63311f4525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1605756610
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An ECS (Entity Component System) for Python";
> +    homepage = "https://github.com/benmoran56/esper";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    platforms = lib.platforms.unix;

Why do we need this?
