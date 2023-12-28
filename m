From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] approxmc: init at 4.1.23
Date: Thu, 28 Dec 2023 16:46:03 +0000
Message-ID: <277278.rc1437777836@nixpkgs.nixlore.dev>
In-Reply-To: <277278.patch.708f1b7d3c3e@nixpkgs.nixlore.dev>
References: <277278@nixpkgs.nixlore.dev> <277278.patch.708f1b7d3c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277278#discussion_r1437777836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/approxmc/package.nix b/pkgs/by-name/ap/approxmc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Approximate Model Counter";
> +    homepage = "https://github.com/meelgroup/approxmc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ t4ccer ];
> +    mainProgram = "approxmc";
> +  };

Set meta.platforms
