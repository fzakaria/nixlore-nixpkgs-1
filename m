From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-6_2: init at 6.2.5
Date: Thu, 13 Nov 2025 07:58:16 +0000
Message-ID: <407143.rc2522131679@nixpkgs.nixlore.dev>
In-Reply-To: <407143.patch.a222c46d3c13@nixpkgs.nixlore.dev>
References: <407143@nixpkgs.nixlore.dev> <407143.patch.a222c46d3c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407143#discussion_r2522131679
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/6.2.nix b/pkgs/tools/misc/graylog/6.2.nix
> @@ -0,0 +1,10 @@
> +{ callPackage, lib, ... }:
> +let
> +  buildGraylog = callPackage ./graylog.nix { };
> +in
> +buildGraylog {
> +  version = "6.2.5";
> +  hash = "sha256-vlUqwiJMoMVODhjGs5s4J3de23NXdIFT8eRNZFanQpw=";

```diff
-  version = "6.2.5";
-  hash = "sha256-vlUqwiJMoMVODhjGs5s4J3de23NXdIFT8eRNZFanQpw=";
+  version = "6.2.9";
+  hash = "sha256-udq/LDIgxoesKPkFp/U68Fc6OBQdyFTG3RfSsAINp8I=";
```

let's get 6.2 up to the newest version, otherwise lgtm & builds
