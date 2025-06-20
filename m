From: "vaisriv" <vaisriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.timple: init at 0.1.8
Date: Fri, 20 Jun 2025 02:35:49 +0000
Message-ID: <418308.rc2157928125@nixpkgs.nixlore.dev>
In-Reply-To: <418308.patch.5de22fc6efad@nixpkgs.nixlore.dev>
References: <418308@nixpkgs.nixlore.dev> <418308.patch.5de22fc6efad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418308#discussion_r2157928125
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timple/default.nix b/pkgs/development/python-modules/timple/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    numpy
> +  ];
> +
> +  pythonImportsCheck = [ "timple" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Seems like the convention is still in dispute, but I'm not going to die on the hill of `with lib`lol.
