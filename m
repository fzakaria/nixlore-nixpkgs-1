From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Sun, 24 Dec 2023 21:39:22 +0000
Message-ID: <276547.rc1435882007@nixpkgs.nixlore.dev>
In-Reply-To: <276547.patch.60518d6a5245@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.patch.60518d6a5245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1435882007
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pyload.nix b/nixos/tests/pyload.nix
> @@ -0,0 +1,35 @@
> [...]
> +    with subtest("Web interface accessible locally"):
> +        # Wait until server accepts connections
> +        machine.wait_until_succeeds("curl -fs localhost:9876")
> +
> +    client.wait_for_unit("network.target")
> +
> +    with subtest("Web interface accessible from a different machine"):
> +        # Wait until server accepts connections

Same.
