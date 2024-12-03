From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clusternet: init at 0.17.1
Date: Tue, 03 Dec 2024 08:42:57 +0000
Message-ID: <357644.rc1867273261@nixpkgs.nixlore.dev>
In-Reply-To: <357644.patch.0fb01611f304@nixpkgs.nixlore.dev>
References: <357644@nixpkgs.nixlore.dev> <357644.patch.0fb01611f304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357644#discussion_r1867273261
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clusternet/package.nix b/pkgs/by-name/cl/clusternet/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "CNCF Sandbox Project for managing your Kubernetes clusters";
> +    homepage = "https://github.com/clusternet/clusternet";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ genga898 ];

missing `mainProgram`?
