From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aactivator: init at 2.0.0
Date: Thu, 21 Nov 2024 13:49:55 +0000
Message-ID: <357493.rc1852137337@nixpkgs.nixlore.dev>
In-Reply-To: <357493.patch.6229cb20ccf3@nixpkgs.nixlore.dev>
References: <357493@nixpkgs.nixlore.dev> <357493.patch.6229cb20ccf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357493#discussion_r1852137337
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aactivator/package.nix b/pkgs/by-name/aa/aactivator/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "tests/integration_test.py"
> +  ];
> +
> +  meta = {
> +    description = "Automatically activate Python virtualenvs (and other environments).";
> +    homepage = "https://github.com/Yelp/aactivator";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ keller00 ];

Missing `mainProgram`
