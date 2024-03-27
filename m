From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga: init at 1.5.0
Date: Wed, 27 Mar 2024 05:47:34 +0000
Message-ID: <295024.rc1540502498@nixpkgs.nixlore.dev>
In-Reply-To: <295024.patch.888bfb2eb4a5@nixpkgs.nixlore.dev>
References: <295024@nixpkgs.nixlore.dev> <295024.patch.888bfb2eb4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295024#discussion_r1540502498
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  subPackages = [ "cmd/${pname}" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/openfga/openfga";
> +    description = "A high-performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ lucperkins ];

Can you add `mainProgram` and `platforms`?
