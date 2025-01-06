From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Mon, 06 Jan 2025 16:29:40 +0000
Message-ID: <336623.rc1904367841@nixpkgs.nixlore.dev>
In-Reply-To: <336623.patch.a322c9280a96@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.patch.a322c9280a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1904367841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
> +
> +  meta = {
> +    description = "Full featured Z-Wave Control Panel and MQTT Gateway";
> +    homepage = "https://zwave-js.github.io/zwave-js-ui/";
> +    license = lib.licenses.mit;
> +    downloadPage = "https://github.com/zwave-js/zwave-js-ui/releases";
> +    changelog = "https://github.com/zwave-js/zwave-js-ui/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/zwave-js/zwave-js-ui/blob/v${version}/CHANGELOG.md";
```
