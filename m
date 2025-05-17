From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mistralai: init at 1.7.0
Date: Sat, 17 May 2025 19:48:32 +0000
Message-ID: <407954.rc2094197162@nixpkgs.nixlore.dev>
In-Reply-To: <407954.patch.63f506dbfbfc@nixpkgs.nixlore.dev>
References: <407954@nixpkgs.nixlore.dev> <407954.patch.63f506dbfbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407954#discussion_r2094197162
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  dependencies = [
> +    eval-type-backport
> +    httpx
> +    pydantic
> +    python-dateutil
> +    typing-inspection
> +  ];
> +

Add `pythonImportsCheck`.
