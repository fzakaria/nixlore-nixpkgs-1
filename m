From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Tue, 03 Sep 2024 22:59:27 +0000
Message-ID: <335998.rc1742792859@nixpkgs.nixlore.dev>
In-Reply-To: <335998.rc1742734221@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.rc1742734221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1742792859
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/webui.nix b/pkgs/by-name/cl/clash-verge-rev/webui.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -r dist $out
> +
> +    runHook postInstall
> +  '';
> +}

Why need meta? It is only for building clash-verge-rev itself not for user.
