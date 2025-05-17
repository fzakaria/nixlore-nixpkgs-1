From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mistralai: init at 1.7.0
Date: Sat, 17 May 2025 19:47:37 +0000
Message-ID: <407954.rc2094197086@nixpkgs.nixlore.dev>
In-Reply-To: <407954.patch.63f506dbfbfc@nixpkgs.nixlore.dev>
References: <407954@nixpkgs.nixlore.dev> <407954.patch.63f506dbfbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407954#discussion_r2094197086
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    python-dateutil
> +    typing-inspection
> +  ];
> +
> +  meta = {
> +    description = "MistralAi Python SDK";
> +    homepage = "https://github.com/mistralai/client-python";
> +    changelog = "https://github.com/mistralai/client-python/releases/tag/${src.tag}";

tag is not set.
