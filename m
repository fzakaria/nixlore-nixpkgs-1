From: "jbrocher" <jbrocher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mistralai: init at 1.7.0
Date: Sun, 18 May 2025 08:48:00 +0000
Message-ID: <407954.rc2094437520@nixpkgs.nixlore.dev>
In-Reply-To: <407954.rc2094197133@nixpkgs.nixlore.dev>
References: <407954@nixpkgs.nixlore.dev> <407954.rc2094197133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407954#discussion_r2094437520
X-GitHub-Login: jbrocher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "MistralAi Python SDK";
> +    homepage = "https://github.com/mistralai/client-python";
> +    changelog = "https://github.com/mistralai/client-python/releases/tag/${src.tag}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [jbr];

It's not necessary, but isn't the `with` form more consistent with how other packages are set up ?
