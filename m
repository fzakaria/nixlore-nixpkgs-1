From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bankstown-lv2: init at 1.1.0
Date: Tue, 23 Jan 2024 11:25:40 +0000
Message-ID: <281307.rc1463128608@nixpkgs.nixlore.dev>
In-Reply-To: <281307.rc1460463320@nixpkgs.nixlore.dev>
References: <281307@nixpkgs.nixlore.dev> <281307.rc1460463320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281307#discussion_r1463128608
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bankstown-lv2/package.nix b/pkgs/by-name/ba/bankstown-lv2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    lv2
> +  ];

That it doesn't require lv2 doesn't mean it should not have lv2 as an input.
But in this case it indeed does not link against lv2, and the output doesn't reference lv2.
So we can drop the dependency.
Thanks
