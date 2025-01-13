From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: init at 2024.12.1
Date: Mon, 13 Jan 2025 14:43:37 +0000
Message-ID: <371765.rc1913304425@nixpkgs.nixlore.dev>
In-Reply-To: <371765.patch.98fdeec1614a@nixpkgs.nixlore.dev>
References: <371765@nixpkgs.nixlore.dev> <371765.patch.98fdeec1614a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371765#discussion_r1913304425
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "GUI inspector for the appium UI automation tool";
> +    homepage = "https://appium.github.io/appium-inspector";
> +    license = lib.licenses.asl20;

```suggestion
    homepage = "https://appium.github.io/appium-inspector";
    changelog = "https://github.com/appium/appium-inspector/releases/tag/v${version}";
    license = lib.licenses.asl20;
```
