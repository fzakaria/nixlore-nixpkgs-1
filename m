From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Sun, 24 Dec 2023 21:39:17 +0000
Message-ID: <276547.rc1435882003@nixpkgs.nixlore.dev>
In-Reply-To: <276547.patch.60518d6a5245@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.patch.60518d6a5245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1435882003
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pyload.nix b/nixos/tests/pyload.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("pyload.service")
> +
> +    with subtest("Web interface accessible locally"):
> +        # Wait until server accepts connections

Nit: useless comment.
