From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Sun, 21 Jan 2024 15:56:27 +0000
Message-ID: <278526.rc1460961472@nixpkgs.nixlore.dev>
In-Reply-To: <278526.rc1441156792@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.rc1441156792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1460961472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overseerr/default.nix b/pkgs/servers/overseerr/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    makeWrapper '${nodejs}/bin/node' "$out/bin/overseerr" \
> +      --add-flags "$out/libexec/overseerr/deps/overseerr/dist/index.js" \
> +      --set NODE_ENV production
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    (

Why it would be problematic?
