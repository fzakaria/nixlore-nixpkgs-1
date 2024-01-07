From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neural-amp-modeler-lv2: init at 0.1.3
Date: Sun, 07 Jan 2024 11:00:21 +0000
Message-ID: <279284.rc1443983328@nixpkgs.nixlore.dev>
In-Reply-To: <279284.patch.bb61278fd0a2@nixpkgs.nixlore.dev>
References: <279284@nixpkgs.nixlore.dev> <279284.patch.bb61278fd0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279284#discussion_r1443983328
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    maintainers = [ lib.maintainers.viraptor ];

my comment about neat code about, simply using `lib.maintainers`, without  unnecessary `with`
