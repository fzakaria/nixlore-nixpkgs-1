From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Tue, 03 Jun 2025 14:32:57 +0000
Message-ID: <368929.rc2124048958@nixpkgs.nixlore.dev>
In-Reply-To: <368929.rc2122202813@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.rc2122202813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r2124048958
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/ldk-node/default.nix b/pkgs/by-name/al/albyhub/ldk-node/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    description = "Embeds the LDK node implementation compiled as shared library objects";
> +    homepage = "https://github.com/getAlby/ldk-node";
> +    changelog = "https://github.com/getAlby/ldk-node/blob/${src.rev}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ bleetube ];

agreed, I restored the platforms for ldk-node
