From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matugen: init at 2.2.0
Date: Mon, 06 May 2024 15:50:34 +0000
Message-ID: <309592.rc1591204224@nixpkgs.nixlore.dev>
In-Reply-To: <309592.rc1591198410@nixpkgs.nixlore.dev>
References: <309592@nixpkgs.nixlore.dev> <309592.rc1591198410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309592#discussion_r1591204224
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matugen/package.nix b/pkgs/by-name/ma/matugen/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A material you color generation tool";
> +    homepage = "git@github.com:InioX/matugen.git";
> +    changelog = "https://github.com/InioX/matugen/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ];

non other than i forgot , fixing now
