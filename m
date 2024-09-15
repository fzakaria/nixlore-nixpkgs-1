From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sun, 15 Sep 2024 17:05:18 +0000
Message-ID: <337953.rc1760145970@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1755174091@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1755174091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1760145970
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrixzulipbridge/package.nix b/pkgs/by-name/ma/matrixzulipbridge/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = {
> +    description = "atrix puppeting appservice bridge for Zulip";
> +    homepage = "https://github.com/GearKite/MatrixZulipBridge";
> +    changelog = "https://github.com/GearKite/MatrixZulipBridge/releases/tag/v${version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ robertrichter ];
> +    mainProgram = "matrix-zulip-bridge";

> But when you inspect the results, the "binary" is called `matrix-zulip-bridge`. Wouldn't that then apply better?

Oh. Yes, that's better.
