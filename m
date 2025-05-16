From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Fri, 16 May 2025 10:01:40 +0000
Message-ID: <404038.rc2092750180@nixpkgs.nixlore.dev>
In-Reply-To: <404038.rc2092744492@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.rc2092744492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2092750180
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/teamfinalmouse/xpanel-linux-permissions";
> +    description = "udev rules that give NixOS permission to communicate with Finalmouse mice";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      emilia
> +    ];

There is not program to be set:
```
result
└── lib
    └── udev
        └── rules.d
            └── 70-finalmouse.rules
```
