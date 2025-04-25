From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Fri, 25 Apr 2025 21:29:57 +0000
Message-ID: <401584.rc2060902993@nixpkgs.nixlore.dev>
In-Reply-To: <401584.patch.cfc0080deeeb@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.patch.cfc0080deeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2060902993
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libre-graph-api-cpp-qt-client
> +    kdsingleapplication
> +  ];
> +
> +  wrapGApps = false;
> +  meta = {
> +    description = "Desktop Application for OpenCloud";
> +    homepage = "https://opencloud.eu/en";

```suggestion
    homepage = "https://opencloud.eu/en";
    downloadPage = "https://github.com/opencloud-eu/desktop";
    changelog = "https://github.com/opencloud-eu/desktop/releases/tag/v${finalAttrs.version}";
```
