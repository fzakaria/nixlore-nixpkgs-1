From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added ory oathkeeper
Date: Tue, 09 Jul 2024 16:00:41 +0000
Message-ID: <324509.rc1670788568@nixpkgs.nixlore.dev>
In-Reply-To: <324509.patch.56295005ef2d@nixpkgs.nixlore.dev>
References: <324509@nixpkgs.nixlore.dev> <324509.patch.56295005ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324509#discussion_r1670788568
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "-X github.com/ory/oathkeeper/internal/driver/config.Commit=${commit}"
> +  ];
> +
> +  meta = {
> +    description = "Open-source identity and access proxy that authorizes HTTP requests based on sets of rules";
> +    homepage = "https://www.ory.sh/oathkeeper/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ camcalaquian ];

Missing `mainProgram`
