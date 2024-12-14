From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sat, 14 Dec 2024 09:52:54 +0000
Message-ID: <365142.rc1885002947@nixpkgs.nixlore.dev>
In-Reply-To: <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.patch.90267ec8ee7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885002947
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      "-DXAL_WEBVIEW_USE_QT=OFF"
> +    ]
> +    ++ lib.optionals (!withQtErrorWindow) [
> +      "-DENABLE_QT_ERROR_UI=OFF"
> +    ];
> +
> +  meta = {
> +    description = "Unofficial *NIX launcher of Minecraft: Bedrock Edition using Android - CLI launcher";

Feels a bit wordy IMO

```suggestion
    description = "Unofficial *NIX launcher of Minecraft: Bedrock Edition";
```
