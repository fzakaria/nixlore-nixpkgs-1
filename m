From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatd: init at 1.1.2
Date: Mon, 08 Jul 2024 15:48:44 +0000
Message-ID: <325099.rc1668889321@nixpkgs.nixlore.dev>
In-Reply-To: <325099.rc1668817300@nixpkgs.nixlore.dev>
References: <325099@nixpkgs.nixlore.dev> <325099.rc1668817300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325099#discussion_r1668889321
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    ++ (lib.optional (!stdenv.isDarwin) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/darwin")
> +    ++ (lib.optional (!stdenv.isLinux) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/linux")
> +    )}
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = with lib; {

done
